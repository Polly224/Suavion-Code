//B - Reversals
if(attack == AT_NSPECIAL || attack == AT_FSPECIAL || attack == AT_DSPECIAL || attack == AT_USPECIAL){
    trigger_b_reverse();
}

if(attack == AT_FSPECIAL){
    if(window == 2){
        if(special_pressed){
            window = 3;
            window_timer = 0;
            destroy_hitboxes();
        }
    }
    can_fast_fall = false;
}

if(attack == AT_USPECIAL){
    if(window == 1 && window_timer == 1){
        times_through = 0;
    }
    if(window == 2){
        if(window_timer == get_window_value(attack, 2, AG_WINDOW_LENGTH)){
            if(times_through < 10){
                times_through++;
                window_timer = 0;
            }
        }
        if(!joy_pad_idle){
            hsp += lengthdir_x(1, joy_dir);
            vsp += lengthdir_y(1, joy_dir);
        } else {
            hsp *= .6;
            vsp *= .6;
        }
        var fly_dir = point_direction(0,0,hsp,vsp);
        var fly_dist = point_distance(0,0,hsp,vsp);
        var max_speed = 12;
        if(fly_dist > max_speed){
            hsp = lengthdir_x(max_speed, fly_dir);
            vsp = lengthdir_y(max_speed, fly_dir);
        }
        if(special_pressed && times_through > 0){
            window = 4;
            window_timer = 0;
        }
        if(shield_pressed){
            window = 3;
            window_timer = 0;
        }
    }
    if(window > 3 && window < 6 && window_timer == get_window_value(attack, window, AG_WINDOW_LENGTH)){
        window++;
        window_timer = 0;
    }
}
//menu can be jump cancelled
if(attack == AT_DSPECIAL){
    if(window == 2){
    	can_jump = true;
    }
}
//down tilt can be jump cancelled if it has hit an opponent
if(attack == AT_DTILT){
	if(window == 3 && has_hit == true){
		can_jump = true;
	}
}
//forward strong can be jump cancelled if it's at window 3 (the pause before the kick)
if(attack == AT_FSTRONG){
    if(window == 3){
    	can_jump = true;
    }
}
//forward strong goes through platforms
if(attack == AT_FSTRONG){
    if(window == 4){
    	fall_through = true;
    }
}
//down tilt can be jump cancelled if it's being used mid-air
if(attack == AT_DTILT){
    if(free == true){
        can_jump = true;
    }
    off_edge = true;
}    
//makes sure the menu stays active (loops down special continuously)
if(attack == AT_DSPECIAL){
	if(window == 2 && window_timer == 2){
		window_timer = 1
	}
}
//makes the cursor move in the summon menu
if(attack == AT_DSPECIAL){
    if(left_hard_pressed == true or right_hard_pressed == true){
        if(canswitchsummon == 0){
            sound_play(sound_get("menumove"));
        }
    }
}
//fixes a glitch where the menu appears if you parry or roll after the menu is closed
if(attack == AT_DSPECIAL){
	menuopen = 1;
}
if(attack == AT_DSPECIAL && window == 3){
	menuopen = 0;
}
//activates the correct summon when neutral special is used
if(attack == AT_NSPECIAL && window == 4 && window_timer == 4){
	window = selectedsummon + 5;
}
//makes sure the attack ends once the summon ends
if(attack == AT_NSPECIAL && window == 5 + selectedsummon){
	if(window_timer == 10){
		window = 9;
		move_cooldown[AT_NSPECIAL] = 1000;
	}
}
//makes sure you don't go zoom while using the summon
if(attack == AT_NSPECIAL && hsp > 5){
	set_window_value(AT_NSPECIAL, 1, AG_WINDOW_HSPEED, 3);
	set_window_value(AT_NSPECIAL, 1, AG_WINDOW_HSPEED_TYPE, 2);
}
//makes the cooldown of nspecial go down to near 0 when you change summons
if(attack == AT_DSPECIAL && window == 2 && selectedsummon != previoussummon && attack_pressed == true){
	move_cooldown[AT_NSPECIAL] = move_cooldown[AT_NSPECIAL] / 100
}