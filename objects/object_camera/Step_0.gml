pan_speed = 10; 
edge_zone = 200;	

// Get the current camera's X position and width
var _cam = view_camera[0];
var _cam_x = camera_get_view_x(_cam);
var _cam_w = camera_get_view_width(_cam);

// Get the mouse's X position relative to the game window (not the whole room)
var _gui_mouse_x = device_mouse_x_to_gui(0);
var _gui_w = display_get_gui_width();

// Move camera LEFT if mouse is near the left edge
if (_gui_mouse_x < edge_zone) {
    _cam_x -= pan_speed;
}

// Move camera RIGHT if mouse is near the right edge
if (_gui_mouse_x > _gui_w - edge_zone) {
    _cam_x += pan_speed;
}

// Stop the camera from going outside the room's borders
_cam_x = clamp(_cam_x, 0, room_width - _cam_w);

// Apply the new X position to the camera
camera_set_view_pos(_cam, _cam_x, 0);
