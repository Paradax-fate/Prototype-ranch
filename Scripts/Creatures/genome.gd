# This script defines the Genome class, which manages the genetic makeup of a creature.
extends Node
class_name Genome

@export var genes: Dictionary[Enums.Type, Gene]


func modify_stats(stats: Stats):
	for gene in genes.values():
		gene.effect_on_creature(stats)


func _init(stats: Stats, parent_a: Genome = null, parent_b: Genome = null):
	if parent_a == null and parent_b == null:
		genes = random_genes(stats)
	if parent_a == null:
		genes = parent_a.genes.duplicate()
	if parent_b == null:
		genes = parent_b.genes.duplicate()
	if parent_a != null and parent_b != null:
		genes = select_genes(stats, parent_a, parent_b)


func random_genes(stats: Stats):
	var generated_genes: Dictionary[Enums.Type, Gene]
	for type in Enums.Type.values():
		var new_gene = Gene.new(stats[type])
		generated_genes[type] = new_gene
	return generated_genes


func select_genes(stats: Stats, parent_a: Genome, parent_b: Genome):
	var selected_genes: Dictionary[Enums.Type, Gene]
	for type in Enums.Type.values():
		var new_gene = Gene.new(stats[type], parent_a.genes[type], parent_b.genes[type])
		selected_genes[type] = new_gene
	return selected_genes
