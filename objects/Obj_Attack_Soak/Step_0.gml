

if (instance_exists(self)) {
    if (abs(hspeed) > abs(vspeed)) {
        if (hspeed > 0) {
            sprite_index = spr_attack_soak_right;
        } else {
            sprite_index = spr_attack_soak_left;
        }
    } else {
        if (vspeed > 0) {
            sprite_index = spr_attack_soak_down;
        } else {
            sprite_index = spr_attack_soak_up;
        }
    }
}

