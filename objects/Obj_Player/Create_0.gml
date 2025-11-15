move_speed = 1 

tilemap = layer_tilemap_get_id("Tiles_Col");

hp = 10;
hp_total = hp;
damage = 1; 
healed = false;


_stam = 10;
stam_total = _stam;


facing = 0;

level = 1;
xp = 0;
xp_require = 100;

inked_input = "";
ink_casted = false;
ink = 20;
ink_total = ink



function add_xp(_xp_to_add)
{
    xp += _xp_to_add;
    if (xp >= xp_require)
    {
        level++;
        xp -= xp_require
        xp_require *= 1.4;
        
        hp_total += 5;
        hp = hp_total;
        stam_total += 3;
        _stam = stam_total;
        damage += 0.8;
        
        create_dialog([
        {
            name: "LEVEL UP",
            msg: $"LV: {level} \nHP: {hp_total} \nDMG: {damage} \nSTM: {stam_total}"
        }
        ])
    }
}
