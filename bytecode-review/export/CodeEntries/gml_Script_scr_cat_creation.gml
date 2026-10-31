instance_create_layer(480, -128, "Cat", obj_cat);
repeat (argument0)
{
    instance_create_layer(random_range(100, 900), random_range(-128, -200), "Cat", obj_coin);
    instance_create_layer(random_range(100, 900), random_range(-128, -200), "Cat", obj_coin);
    instance_create_layer(random_range(100, 900), random_range(-128, -200), "Cat", obj_coin);
}
