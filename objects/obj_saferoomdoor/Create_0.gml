time_to_open = 240

function open() {
	instance_destroy()
		
	obj_timemanager.timer_is_running = true
		
	audio_stop_sound(mus_hamster_DumSpiroSpero)
	audio_play_sound(mus_where_6, 1, false)
}