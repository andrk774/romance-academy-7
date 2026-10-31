global.laught = 1;
instance_deactivate_object(obj_text_box);
var text = instance_create_layer(160, 148, "Dialoge", obj_text_box);
text.scr = "divertido";
obj_opcion.interactive = 0;
instance_destroy();
