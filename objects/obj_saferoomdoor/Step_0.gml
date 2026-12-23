var dist = point_distance(obj_player.x, obj_player.y, x, y)

if (dist <= 400) {
	time_to_open -= 1
	
	if (time_to_open == 0) {
		open()
	}
}