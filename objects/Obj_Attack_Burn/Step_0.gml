if (instance_exists(Obj_Player)) {
    var target_x = Obj_Player.x;
    var target_y = Obj_Player.y;

    var follow_speed = 0.5; 
    x += (target_x - x) * follow_speed;
    y += (target_y - y) * follow_speed;
}