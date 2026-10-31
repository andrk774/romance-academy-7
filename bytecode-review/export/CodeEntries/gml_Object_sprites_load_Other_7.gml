if (sprite < sprites_total)
{
    sprite++;
    image_index = 0;
}
else
{
    obj_load.Load = 1;
    instance_destroy(obj_load_bar);
    instance_destroy(obj_load_circle);
    instance_destroy();
}
