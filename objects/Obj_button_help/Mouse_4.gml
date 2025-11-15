// Inherit the parent event
event_inherited();

draw_set_font(Font_Courier);

if instance_exists(Obj_controls)
{
    instance_destroy(Obj_controls);
}

else 
{
instance_create_layer(room_width / 2, room_height - 700, "Instances", Obj_controls);
}

draw_set_font(Font_Courier);