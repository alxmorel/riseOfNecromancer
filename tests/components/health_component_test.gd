extends GdUnitTestSuite

## Tests de fumée de HealthComponent : valident aussi l'installation de gdUnit4.


func _create_health(max_health: int) -> HealthComponent:
	var health: HealthComponent = auto_free(HealthComponent.new())
	health.max_health = max_health
	health.current_health = max_health
	return health


func test_take_damage_reduces_current_health() -> void:
	var health := _create_health(100)
	health.take_damage(30)
	assert_int(health.current_health).is_equal(70)


func test_take_damage_never_goes_below_zero_and_emits_died() -> void:
	var health := _create_health(10)
	var died_count: Array[int] = [0]
	health.died.connect(func() -> void: died_count[0] += 1)

	health.take_damage(25)

	assert_int(health.current_health).is_equal(0)
	assert_bool(health.is_alive()).is_false()
	assert_int(died_count[0]).is_equal(1)


func test_heal_is_capped_at_max_health() -> void:
	var health := _create_health(50)
	health.take_damage(20)
	health.heal(100)
	assert_int(health.current_health).is_equal(50)
