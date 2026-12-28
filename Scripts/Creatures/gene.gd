# This script defines the Gene resource, which represents a genetic trait in a creature.
extends Resource
class_name Gene

var _parent_a: Allele
var _parent_b: Allele
var type: Enums.Type


func _init(stat: StatsDef, parent_a: Gene = null, parent_b: Gene = null) -> void:
	self.type = stat.type
	self._parent_a = Allele.new(stat) if parent_a == null else parent_a.get_random_allele()
	self._parent_b = Allele.new(stat) if parent_b == null else parent_b.get_random_allele()


func get_random_allele():
	return [_parent_a, _parent_b].pick_random()


func effect_on_creature(stats: Stats):
	stats.modify_stat(allele_calculation(), type)


func allele_calculation():
	if _parent_a.dominancy == _parent_b.dominancy:
		return (_parent_a.value + _parent_b.value) / 2
	if _parent_a.dominancy == Enums.Dominacy.DOMINANT:
		return _parent_a.value
	if _parent_b.dominancy == Enums.Dominacy.DOMINANT:
		return _parent_b.value
