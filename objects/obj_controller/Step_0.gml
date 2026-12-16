var _pad = gp_id();
var _up = false, _down = false, _left = false, _right = false;

if (_pad != -1)
{
	_up    = gamepad_axis_value(_pad, gp_axislv) < -0.4;
	_down  = gamepad_axis_value(_pad, gp_axislv) > 0.4;
	_left  = gamepad_axis_value(_pad, gp_axislh) < -0.4;
	_right = gamepad_axis_value(_pad, gp_axislh) > 0.4;
}

// computed once per frame here, so every menu can safely read the result
global.stick_up_pressed    = _up    && !global.stick_up;
global.stick_down_pressed  = _down  && !global.stick_down;
global.stick_left_pressed  = _left  && !global.stick_left;
global.stick_right_pressed = _right && !global.stick_right;

global.stick_up = _up;
global.stick_down = _down;
global.stick_left = _left;
global.stick_right = _right;

// ---- controller sprint toggle (left stick click) ----
var _sprint_down = (_pad != -1) ? gamepad_button_check(_pad, gp_stickl) : false;

if (_sprint_down && !sprint_btn_was_down)
{
	global.sprint_toggled = !global.sprint_toggled;
}

sprint_btn_was_down = _sprint_down;

// toggle fullscreen with F4
if (keyboard_check_pressed(vk_f4))
{
	window_set_fullscreen(!window_get_fullscreen());
}