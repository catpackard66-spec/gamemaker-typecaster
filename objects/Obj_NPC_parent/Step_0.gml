if (instance_exists(Obj_Dialogue)) exit;
    
if (instance_exists(Obj_Player) && distance_to_object(Obj_Player) < 8)
{
    can_talk = true;
    if (keyboard_check_pressed(input_key))
    {
        create_dialog(dialog);
        if (door_NPC_next) Obj_Dialogue.next_room = true; 
        if (Door_NPC_prev) Obj_Dialogue.prev_room = true;
    }
}
else 
{
	can_talk = false
}