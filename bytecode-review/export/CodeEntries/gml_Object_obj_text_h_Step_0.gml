if (x < 1524)
{
    x += 1.5;
}
else
{
    var transition = instance_create_depth(0, 0, depth - 1, obj_transition);
    transition.out = 1;
}
if (x < 1100)
{
    num = 0;
}
else
{
    num = 1;
}
