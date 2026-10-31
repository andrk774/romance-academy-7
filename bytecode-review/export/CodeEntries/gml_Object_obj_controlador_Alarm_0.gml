if (room == rm_game)
{
    var text = instance_create_layer(160, 148, "Dialoge", obj_text_box);
    text.scr = global.quest;
}
global.textbox = 1;
old_quest = global.quest;
