var _dir = point_direction(x, y, mouse_x, mouse_y);


if (tg == true)
{

    var _x_force, _y_force;

	_x_force = lengthdir_x(100, _dir) * 1000;

	_y_force = lengthdir_y(100, _dir) * 1000;


	physics_apply_impulse(x, y, _x_force, _y_force);

	
	tg = false

}