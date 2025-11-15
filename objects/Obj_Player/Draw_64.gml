var _dx = 16;
var _dy = 16; 
var _barw = 256;
var _barh = 32;

//properties 
draw_set_font(Font_Courier);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

//hpbar
var _health_barw = _barw * (hp / hp_total);

draw_sprite_stretched(spr_box, 0, _dx, _dy, _barw, _barh);
draw_sprite_stretched_ext(spr_box, 1, _dx, _dy, _health_barw, _barh, c_red, 0.6);

draw_text(_dx + _barw / 2, _dy + _barh / 2, "HP");


//XP 
var _xp_barw = _barw * (xp / xp_require)
_dy += _barh + 8;
 
draw_sprite_stretched(spr_box, 0, _dx, _dy, _barw, _barh);
draw_sprite_stretched_ext(spr_box, 1, _dx, _dy, _xp_barw, _barh, c_blue, 0.6);

draw_text(_dx + _barw/2, _dy +_barh/2, $"LV {level}");

//stam bar
var _stam_barw = _barw * (_stam/ stam_total);
_dy += _barh + 16;

draw_sprite_stretched(spr_box, 0, _dx, _dy, _barw, _barh);
draw_sprite_stretched_ext(spr_box, 1, _dx, _dy, _stam_barw, _barh, c_green, 0.6);

draw_text(_dx + _barw / 2, _dy + _barh / 2, "STAMNIA");

//ink bar
var _ink_barw = _barw * (ink/ ink_total);
_dy += _barh + 16;

draw_sprite_stretched(spr_box, 0, _dx, _dy, _barw, _barh);
draw_sprite_stretched_ext(spr_box, 1, _dx, _dy, _ink_barw, _barh, c_black, 0.6);

draw_text(_dx + _barw / 2, _dy + _barh / 2, "INK");

draw_text(20, 20, "Spell: " + inked_input);
draw_text(20, 50, "Ink: " + string(ink) + "/" + string(ink_total));

//reset properties 
draw_set_halign(fa_left);
draw_set_valign(fa_top);