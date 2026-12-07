var _sliders_on_goal = 0;

with (HOLDMINIGAME_END_OBJ) {
    if (place_meeting(x, y, HoldMINIGAME_OBJ)) {
        _sliders_on_goal += 1;
    }
}

if (_sliders_on_goal >= 3) {
    room_goto(Room3);
}