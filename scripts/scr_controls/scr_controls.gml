// ---- gamepad setup ----
function gp_id()
{
	for (var i = 0; i < 4; i++)
	{
		if (gamepad_is_connected(i)) return i;
	}
	return -1;
}

// ---- movement (held) ----
function key_up()
{
	var _pad = gp_id();
	var _stick = (_pad != -1) ? (gamepad_axis_value(_pad, gp_axislv) < -0.4) : false;
	var _dpad  = (_pad != -1) ? gamepad_button_check(_pad, gp_padu) : false;
	return keyboard_check(global.upbutton) || keyboard_check(vk_up) || _stick || _dpad;
}

function key_down()
{
	var _pad = gp_id();
	var _stick = (_pad != -1) ? (gamepad_axis_value(_pad, gp_axislv) > 0.4) : false;
	var _dpad  = (_pad != -1) ? gamepad_button_check(_pad, gp_padd) : false;
	return keyboard_check(global.downbutton) || keyboard_check(vk_down) || _stick || _dpad;
}

function key_left()
{
	var _pad = gp_id();
	var _stick = (_pad != -1) ? (gamepad_axis_value(_pad, gp_axislh) < -0.4) : false;
	var _dpad  = (_pad != -1) ? gamepad_button_check(_pad, gp_padl) : false;
	return keyboard_check(global.leftbutton) || keyboard_check(vk_left) || _stick || _dpad;
}

function key_right()
{
	var _pad = gp_id();
	var _stick = (_pad != -1) ? (gamepad_axis_value(_pad, gp_axislh) > 0.4) : false;
	var _dpad  = (_pad != -1) ? gamepad_button_check(_pad, gp_padr) : false;
	return keyboard_check(global.rightbutton) || keyboard_check(vk_right) || _stick || _dpad;
}

// ---- action buttons (held) ----
// sprint: Shift on keyboard, left stick CLICK on controller
// sprint: HELD Shift on keyboard, TOGGLED by left stick click on controller
function key_sprint()
{
	return keyboard_check(global.sprintbutton) || keyboard_check(vk_shift) || global.sprint_toggled;
}

// select / cancel: swapped on controller only (A <-> B). Keyboard stays Z / X.
function key_select()
{
	var _pad = gp_id();
	var _btn = (_pad != -1) ? gamepad_button_check(_pad, gp_face2) : false;
	return keyboard_check(global.selectbutton) || keyboard_check(vk_enter) || _btn;
}

function key_cancel()
{
	var _pad = gp_id();
	var _btn = (_pad != -1) ? gamepad_button_check(_pad, gp_face1) : false;
	return keyboard_check(global.cancelbutton) || _btn;
}

// C menu: C on keyboard, Y on controller
function key_cmenu_pressed()
{
	var _pad = gp_id();
	var _btn = (_pad != -1) ? gamepad_button_check_pressed(_pad, gp_face4) : false;
	return keyboard_check_pressed(global.cmenubutton) || _btn;
}

// ---- "pressed this frame" (menus) ----
function key_up_pressed()
{
	var _pad = gp_id();
	var _btn = (_pad != -1) ? gamepad_button_check_pressed(_pad, gp_padu) : false;
	return keyboard_check_pressed(global.upbutton) || keyboard_check_pressed(vk_up) || _btn || global.stick_up_pressed;
}

function key_down_pressed()
{
	var _pad = gp_id();
	var _btn = (_pad != -1) ? gamepad_button_check_pressed(_pad, gp_padd) : false;
	return keyboard_check_pressed(global.downbutton) || keyboard_check_pressed(vk_down) || _btn || global.stick_down_pressed;
}

function key_left_pressed()
{
	var _pad = gp_id();
	var _btn = (_pad != -1) ? gamepad_button_check_pressed(_pad, gp_padl) : false;
	return keyboard_check_pressed(global.leftbutton) || keyboard_check_pressed(vk_left) || _btn || global.stick_left_pressed;
}

function key_right_pressed()
{
	var _pad = gp_id();
	var _btn = (_pad != -1) ? gamepad_button_check_pressed(_pad, gp_padr) : false;
	return keyboard_check_pressed(global.rightbutton) || keyboard_check_pressed(vk_right) || _btn || global.stick_right_pressed;
}

// select / cancel pressed: also swapped on controller
function key_select_pressed()
{
	var _pad = gp_id();
	var _btn = (_pad != -1) ? gamepad_button_check_pressed(_pad, gp_face2) : false;
	return keyboard_check_pressed(global.selectbutton) || keyboard_check_pressed(vk_enter) || _btn;
}

function key_cancel_pressed()
{
	var _pad = gp_id();
	var _btn = (_pad != -1) ? gamepad_button_check_pressed(_pad, gp_face1) : false;
	return keyboard_check_pressed(global.cancelbutton) || _btn;
}

// pause menu: Esc on keyboard, Select/Back on controller
function key_pause_pressed()
{
	var _pad = gp_id();
	var _btn = (_pad != -1) ? gamepad_button_check_pressed(_pad, gp_select) : false;
	return keyboard_check_pressed(vk_escape) || _btn;
}
function keys_to_string(_arr)
{
	var _str = "";
	for (var i = 0; i < array_length(_arr); i++)
	{
		_str += _arr[i];
		if (i < array_length(_arr) - 1) _str += "|";
	}
	return _str;
}

function string_to_keys(_str)
{
	if (_str == "") return [];
	return string_split(_str, "|");
}