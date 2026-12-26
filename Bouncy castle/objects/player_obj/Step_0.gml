if place_meeting(x + 4, y + 4, wall_obj)
{
    
	tg = true;

}


if place_meeting(x + 4, y + 4, stairs_obj)
{

	tg = true;

}


if place_meeting(x - 4, y - 4, wall_obj)
{
    
	tg = true;

}


if place_meeting(x - 4, y - 4, stairs_obj)
{

	tg = true;

}






if place_meeting(x + 4, y + 4, wall_2_obj)
{
    
	tg = true;

}


if place_meeting(x + 4, y + 4, stairs_2_obj)
{

	tg = true;

}


if place_meeting(x - 4, y - 4, wall_2_obj)
{
    
	tg = true;

}


if place_meeting(x - 4, y - 4, stairs_2_obj)
{

	tg = true;

}





if keyboard_check(ord("A"))
{

	physics_apply_impulse(x, y, -1000, 0);

}


if keyboard_check(ord("D"))
{
   
   physics_apply_impulse(x, y, 1000, 0);
   
}


if place_meeting(x, y, kill_obj)
{

	audio_play_sound(death_snd, 10, false, 5)
	room_restart()

}


if place_meeting(x, y, spike_obj)
{

	audio_play_sound(death_snd, 10, false, 5)
	room_restart()

}

if place_meeting(x, y, saw_x_obj)
{

	audio_play_sound(death_snd, 10, false, 5)
	room_restart()

}


if place_meeting(x, y, saw_y_obj)
{

	audio_play_sound(death_snd, 10, false, 5)
	room_restart()

}


