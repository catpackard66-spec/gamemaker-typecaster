for (var i = 0; i < max_spawns; i++) {
    var spawn_x = x + irandom_range(-10, 10);
    var spawn_y = y + irandom_range(-10, 10);

    instance_create_layer(spawn_x, spawn_y, "Instances", Obj_Enemy_eraser);
    spawn_count += 1;
}

if (spawn_count == 10) {
    instance_destroy();
}