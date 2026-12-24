if dead {
	if deadTimer == 20 {
		sprite_index = TheLurkerSprDead
		deadTimer -= 1
	}
	else if deadTimer == 0 {
		instance_destroy()
	}
	else {
	deadTimer -= 1
	}
	exit
}

moveDir = 1

if moveDir > 0 {
	sprite_index = TheLurkerSprRight
}
else if moveDir < 0 {
	sprite_index = TheLurkerSprLeft
}

if obj_player.is_in_locker {
	moveDir *= 2
}

x += moveDir * 20
y = obj_player.y * 0.1 + y * 0.9

obj_darkness.x = x
obj_darkness.y = y

// Check if gotcha

if (obj_player.x <= x and !obj_player.is_in_locker) {
	camera = view_camera[0]
	var cur_x = camera_get_view_x(camera);
	var cur_y = camera_get_view_y(camera);
	instance_create_layer(cur_x, cur_y, "VisualEffects", obj_darkscreen)
	obj_timemanager.remaining_time -= round(0.5 * 60 * 60)
	
	audio_play_sound(snd_TheLurkerGotchaSound, 2, false)
	
	instance_destroy()
}


// If the entity falls off the bottom, jump back to the start (for testing)
if (y > 50000) { //
    instance_destroy()
}

if (point_distance(obj_player.x, obj_player.y, x, y) > 60 * 100) {
	instance_destroy()
}

if (x - obj_player.x > 15 * 100 && obj_player.is_in_locker) {
	camera = view_camera[0]
	var cur_x = camera_get_view_x(camera);
	var cur_y = camera_get_view_y(camera);
	instance_create_layer(cur_x, cur_y, "VisualEffects", obj_darkscreen)
	audio_play_sound(dragon_studio_dramatic_thud_stinger_631487__1_, 2, false)
	instance_destroy()
}