instance_activate_object(obj_text_box);
if (!instance_exists(obj_laught_controller))
{
    instance_create_layer(0, 0, "Cat", obj_laught_controller);
}
global.laught = 0;
audio_resume_sound(mus_game);
instance_destroy();
