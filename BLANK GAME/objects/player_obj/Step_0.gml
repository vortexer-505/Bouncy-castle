if place_meeting(x + 2, y + 2, wall_obj)
{
    
	tg = true;

}


if place_meeting(x + 2, y + 2, stairs_obj)
{

	tg = true;

}


if place_meeting(x - 2, y - 2, wall_obj)
{
    
	tg = true;

}


if place_meeting(x - 2, y - 2, stairs_obj)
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

	room_restart()

}


if place_meeting(x, y, spike_obj)
{

	room_restart()

}


if place_meeting(x, y, saw_x_obj)
{

	room_restart()

}


if place_meeting(x, y, saw_y_obj)
{

	room_restart()

}