global.letra = "";
x = 226;
y = 495;
image_xscale = 2.5;
image_yscale = 2.5;
image_speed = 0;
image_index = 0;
if (!instance_exists(obj_giffany_mouth))
{
    instance_create_depth(x, y, depth - 1, obj_giffany_mouth);
}
if (!instance_exists(obj_giffany_eyes))
{
    instance_create_depth(x, y, depth - 1, obj_giffany_eyes);
}
al = 1;
if (global.quest == "inicio")
{
    image_index = 0;
}
else
{
    image_index = 1;
}
