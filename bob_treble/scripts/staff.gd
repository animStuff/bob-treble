extends Node2D

# setting the line width on the basis of the end note placements
func set_all_end_x(global_end_x: float) -> void:
	for child in get_children():
		if child is Line2D:
			var line := child as Line2D
			var pt: Vector2 = line.get_point_position(1)
			pt.x = line.to_local(Vector2(global_end_x, line.to_global(pt).y)).x
			line.set_point_position(1, pt)
			
