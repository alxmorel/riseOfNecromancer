extends CharacterBody2D

## Player - Joueur contrôlé par l'utilisateur
## Architecture modulaire basée sur des composants

# Composants (optionnels pour migration progressive)
@onready var health: HealthComponent = $HealthComponent if has_node("HealthComponent") else null
@onready var necro_energy: NecroEnergyComponent = $NecroEnergyComponent if has_node("NecroEnergyComponent") else null
@onready var movement: MovementComponent = $MovementComponent if has_node("MovementComponent") else null
@onready var animation: AnimationComponent = $AnimationComponent if has_node("AnimationComponent") else null
@onready var inventory: InventoryComponent = $InventoryComponent if has_node("InventoryComponent") else null
@onready var inventory_ui: InventoryUI = $InventoryUI if has_node("InventoryUI") else null

# UI
@onready var health_bar_rect: ColorRect = $CanvasLayer/HealthBar/HealthBarRect
@onready var necro_bar_rect: ColorRect = $CanvasLayer/NecroBar/NecroBarRect

# Configuration export
@export var speed: float = 200.0

# État
enum State { IDLE, WALKING, ATTACKING }
var current_state: State = State.IDLE

func _ready():
	add_to_group("players")
	
	# Restaurer l'état du joueur
	await get_tree().process_frame  # Attendre que tous les composants soient prêts
	Global.restore_player_state(self)
	
	# Vérifier que les composants sont présents
	_check_components()
	
	_setup_components()
	_connect_signals()
	
	# Configurer l'inventaire UI
	if inventory and inventory_ui:
		inventory_ui.setup(inventory)
	
	# Lancer l'animation idle par défaut
	if animation:
		animation.play("idle", "south")

func _check_components():
	"""Vérifie la présence des composants et affiche des avertissements"""
	var missing_components = []
	
	if not health:
		missing_components.append("HealthComponent")
	if not necro_energy:
		missing_components.append("NecroEnergyComponent")
	if not movement:
		missing_components.append("MovementComponent")
	if not animation:
		missing_components.append("AnimationComponent")
	if not inventory:
		missing_components.append("InventoryComponent")
	if not inventory_ui:
		missing_components.append("InventoryUI")
	
	if missing_components.size() > 0:
		push_warning("⚠️ Player: Composants manquants: " + ", ".join(missing_components))
		push_warning("   Ajoutez ces nœuds dans player.tscn pour activer toutes les fonctionnalités")

func _setup_components():
	"""Configure les composants avec les valeurs appropriées"""
	if movement:
		movement.speed = speed
	
	if animation:
		animation.use_8_directions = true

func _connect_signals():
	"""Connecte les signaux des composants"""
	if health:
		health.died.connect(_on_died)
		health.health_changed.connect(_on_health_changed)
	
	if necro_energy:
		necro_energy.energy_changed.connect(_on_necro_energy_changed)
		necro_energy.energy_consumed.connect(_on_necro_energy_consumed)

func _unhandled_input(event):
	"""Gère les inputs spéciaux (inventaire)"""
	if event.is_action_pressed("toggle_inventory"):
		_toggle_inventory()

func _physics_process(delta):
	# Gestion du mouvement
	_handle_movement_input(delta)
	
	# Appliquer le mouvement
	if movement:
		movement.apply_movement()

func _handle_movement_input(delta):
	"""Gère les inputs de mouvement du joueur"""
	if not movement or not animation:
		return
	
	# Récupérer l'input du joueur
	var input_vector = Vector2.ZERO
	
	input_vector.x = Input.get_axis("ui_left", "ui_right")
	input_vector.y = Input.get_axis("ui_up", "ui_down")
	
	# Clavier ZQSD
	if Input.is_key_pressed(KEY_Q):
		input_vector.x -= 1.0
	if Input.is_key_pressed(KEY_D):
		input_vector.x += 1.0
	if Input.is_key_pressed(KEY_Z):
		input_vector.y -= 1.0
	if Input.is_key_pressed(KEY_S):
		input_vector.y += 1.0
	
	# Logique d'attaque (à implémenter plus tard)
	var is_attacking = false
	
	# Déplacement
	if input_vector.length() > 0 and not is_attacking:
		movement.move_in_direction(input_vector)
		animation.set_state("walk")
		animation.set_direction_from_vector(input_vector)
		current_state = State.WALKING
	elif is_attacking:
		movement.stop()
		animation.set_state("attack")
		current_state = State.ATTACKING
	else:
		movement.stop()
		animation.set_state("idle")
		current_state = State.IDLE

# ========== Méthodes utilitaires ==========

func get_direction_vector() -> Vector2:
	"""Retourne le vecteur de direction du joueur"""
	if animation:
		var direction = animation.get_current_direction()
		match direction:
			"south": return Vector2(0, 1)
			"south_east": return Vector2(1, 1).normalized()
			"east": return Vector2(1, 0)
			"north_east": return Vector2(1, -1).normalized()
			"north": return Vector2(0, -1)
			"north_west": return Vector2(-1, -1).normalized()
			"west": return Vector2(-1, 0)
			"south_west": return Vector2(-1, 1).normalized()
	
	return Vector2(0, 1)  # Défaut: sud

func get_cardinal_direction() -> String:
	"""Retourne la direction cardinale (4 directions)"""
	if animation:
		return animation.get_cardinal_direction()
	return "south"

# ========== Callbacks des signaux ==========

func _on_died():
	"""Appelé quand la santé atteint 0"""
	print("Joueur détruit! Game Over")
	queue_free()

func _on_health_changed(current: int, maximum: int):
	"""Met à jour la barre de vie"""
	if health_bar_rect and health_bar_rect.get_parent():
		var health_percentage = float(current) / float(maximum)
		health_bar_rect.size.x = health_bar_rect.get_parent().size.x * health_percentage

func _on_necro_energy_changed(current: float, maximum: float):
	"""Met à jour la barre d'énergie nécromantique"""
	if necro_bar_rect and necro_bar_rect.get_parent():
		var energy_percentage = current / maximum
		necro_bar_rect.size.x = necro_bar_rect.get_parent().size.x * energy_percentage

func _on_necro_energy_consumed(amount: float, remaining: float):
	"""Appelé quand de l'énergie est consommée"""
	print("⚡ Énergie consommée: -", amount, " (reste: ", remaining, ")")

# ========== Gestion de l'inventaire ==========

func _toggle_inventory():
	"""Ouvre/ferme l'inventaire"""
	if not inventory_ui:
		return
	
	if inventory_ui.visible:
		inventory_ui.close_inventory()
	else:
		inventory_ui.open_inventory()

# ========== API publique (pour compatibilité) ==========

func take_damage(amount: int):
	"""Inflige des dégâts au joueur"""
	if health:
		health.take_damage(amount)
		print("Joueur prend ", amount, " dégâts. Santé: ", health.current_health, "/", health.max_health)
