draw_self();

draw_shadow(1);


if (can_talk && !instance_exists(Obj_Dialogue))
{
    draw_sprite(spr_talk, 0, x, y - 16)
}