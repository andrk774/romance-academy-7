depth = 1;
image_speed = 0;
text = "Abrir Explorador.";
comenzar = 0;
if (os_type == os_windows)
{
    if (global.idioma == "ES")
    {
        image_index = 0;
    }
    else
    {
        image_index = 1;
    }
}
else if (global.idioma == "ES")
{
    image_index = 2;
}
else
{
    image_index = 3;
}
