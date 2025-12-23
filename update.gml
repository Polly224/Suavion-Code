//code for switching between summons in the menu. incredibly inconvenient and underoptimised, but it works and that's what matters. (i'm not good at coding.)
if(attack == AT_DSPECIAL && previoussummon == 0 && right_hard_pressed == true && canswitchsummon == 1){
    previoussummon = 1;
    canswitchsummon = 0;
}
if(attack == AT_DSPECIAL && previoussummon == 0 && left_hard_pressed == true && canswitchsummon == 1){
    previoussummon = 3;
    canswitchsummon = 0;
}
if(attack == AT_DSPECIAL && previoussummon == 1 && canswitchsummon == 1){
    if(right_hard_pressed == true){
        previoussummon = 2;
        canswitchsummon = 0;
    }
    if(left_hard_pressed == true){
        previoussummon = 0;
        canswitchsummon = 0;
    }
}
if(attack == AT_DSPECIAL && previoussummon == 2 && canswitchsummon == 1){
    if(right_hard_pressed == true){
        previoussummon = 3;
        canswitchsummon = 0;
    }
    if(left_hard_pressed == true){
        previoussummon = 1;
        canswitchsummon = 0;
    }
}
if(attack == AT_DSPECIAL && previoussummon == 3 && left_hard_pressed == true && canswitchsummon == 1){
    previoussummon = 2;
    canswitchsummon = 0;
}
if(attack == AT_DSPECIAL && previoussummon == 3 && right_hard_pressed == true && canswitchsummon == 1){
    previoussummon = 0;
    canswitchsummon = 0;
}
if(joy_pad_idle == true){
    canswitchsummon = 1;
}

//code that makes sure your summon and cursor position revert to your previous summon if the menu gets cancelled in any way.
if(attack == AT_DSPECIAL){
    if(window == 2 && attack_pressed == true){
        selectedsummon = previoussummon;
        window = 3;
        sound_play(sound_get("menuselect"));
    }
}
if(attack != AT_DSPECIAL && attack != AT_DSPECIAL_AIR){
    previoussummon = selectedsummon;
    menuopen = 0;
}
if(state != PS_ATTACK_GROUND && state != PS_ATTACK_AIR){
    previoussummon = selectedsummon;
    menuopen = 0;
}
if(attack == AT_DSPECIAL){
    can_jump = true;
}
if(move_cooldown[AT_NSPECIAL] < 0){
    move_cooldown[AT_NSPECIAL] = 0
}