if (instance_exists(Obj_Dialogue)) exit; 
draw_set_color(c_white);

var _hor = keyboard_check(vk_right) - keyboard_check(vk_left);
var _vert = keyboard_check(vk_down) - keyboard_check(vk_up);
var _sprint = keyboard_check(vk_shift)

var _len = _hor!=0 || _vert!=0;
var _dir = point_direction(0, 0, _hor,_vert);
_hor = lengthdir_x(_len, _dir);
_vert = lengthdir_y(_len, _dir);

hor = _hor
vert = _vert
len = _len
dir = _dir

move_and_collide(_hor * move_speed, _vert * move_speed, tilemap, undefined, undefined, undefined, move_speed, move_speed);

if (_sprint != 0)
{
    move_speed = 2
    _stam -= .1
    if (_stam < 0) {
    	_stam = 0
    } 
    if (_stam == 0)
        move_speed = .5
}
else {
	move_speed = 1
    _stam += .1
  if (_stam > stam_total) 
    {
    	_stam = stam_total
    }  
}

if (hp > hp_total) 
    {
    	hp = hp_total
    }  

if (_sprint == 0)
    move_speed = 1

if (ink > ink_total) {
    ink = ink_total;
}

if (_hor != 0 or _vert != 0)
{
    if (_vert > 0) sprite_index = spr_player_walk_down;
    if (_vert < 0) sprite_index = spr_player_walk_up;
    if (_hor > 0) sprite_index = spr_player_walk_right;
    if (_hor < 0) sprite_index = spr_player_walk_left;
    facing = point_direction(0, 0, _hor, _vert);
}
else
 {
	if (sprite_index == spr_player_walk_right) sprite_index = spr_player_idle_left;
    else if (sprite_index == spr_player_walk_left) sprite_index = spr_player_idle_right;
    else if (sprite_index == spr_player_walk_up) sprite_index = spr_player_idle_up;
    else if (sprite_index == spr_player_walk_down) sprite_index = spr_player_idle_down;
}

//slash attack  
if (keyboard_check_pressed(vk_space))
{
    var _inst = instance_create_depth(x, y, depth, Obj_Attack_Slash);
    ink += .01
    _inst.image_angle = facing
    _inst.damage *= damage;
}

// ink attacks
if (!ink_casted) {
    for (var i = ord("A"); i <= ord("Z"); i++) {
        if (keyboard_check_pressed(i)) {
            inked_input += string_lower(chr(i));
        }
    }

    if (keyboard_check_pressed(vk_backspace)) {
        inked_input = string_delete(inked_input, string_length(inked_input), 1);
    }

    if (keyboard_check_pressed(vk_enter)) {
        ink_casted = true;
    }
}

if (ink_casted) {
    var cost = string_length(inked_input);
    var spell = string_lower(inked_input);

    if (spell == "burn" || spell == "glow" || spell == "heal" || spell == "soak") {
        if (ink >= cost) {
            ink -= cost;

            switch (spell) {
                case "burn":
                    instance_create_layer(x, y, "Instances", Obj_Attack_Burn);
                    break;
                case "glow":
                    instance_create_layer(x, y, "Instances", Obj_Attack_Glow);
                    break;
                case "heal":
                    instance_create_layer(x, y, "Instances", Obj_Attack_Heal);
                    break;
                case "soak":
                    instance_create_layer(x, y, "Instances", Obj_Attack_Soak);
                    break;
            }
        } else {
            show_debug_message("Not enough ink to cast " + spell);
        }
    } else {
        show_debug_message("Invalid spell: " + spell);
    }

    inked_input = "";
    ink_casted = false;
}