high_priority_anim_timer = 20

if last_direction >= 0 or last_direction == 0 {
sprite_index = PlayerSpritePunch
}
else if last_direction == -1 {
sprite_index = PlayerSpritePunchLeft
}
image_index = 1

with (TheScorcherObject) {
	if point_distance(obj_player.x, obj_player.y-100, x, y-100) <= 250 {
		if !self.gotcha {
			self.dead = true
		}
	}
}

//with (TheLurkerObj) {
//	if point_distance(obj_player.x, obj_player.y, x, y) <= 300 {
//		self.dead = true
//	}
//}