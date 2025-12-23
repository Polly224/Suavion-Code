//epic draw funny !!!!
if(selectedsummon == 0){
    draw_sprite_ext(sprite_get("summonhud"), 0, temp_x + 180, temp_y - 42, 1, 1, 0, c_white, 1);
}
if(selectedsummon == 1){
    draw_sprite_ext(sprite_get("summonhud"), 1, temp_x + 180, temp_y - 42, 1, 1, 0, c_white, 1);
}
if(selectedsummon == 2){
    draw_sprite_ext(sprite_get("summonhud"), 2, temp_x + 180, temp_y - 42, 1, 1, 0, c_white, 1);
}
if(selectedsummon == 3){
    draw_sprite_ext(sprite_get("summonhud"), 3, temp_x + 180, temp_y - 42, 1, 1, 0, c_white, 1);
}
if(move_cooldown[AT_NSPECIAL] != 0){
    draw_sprite_ext(sprite_get("summonhudnope"), selectedsummon, temp_x + 180, temp_y - 42, 1, 1, 0, c_white, 1);
}
//draw_debug_text(temp_x, temp_y, string(menuopen))
//draw_debug_text(temp_x, temp_y, string(selectedsummon))
//draw_debug_text(temp_x + 10, temp_y + 10, string(previoussummon))
//draw_debug_text(temp_x + 10, temp_y + 10, string(move_cooldown[AT_NSPECIAL]))