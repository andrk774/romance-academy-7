draw_set_color(c_black);
if (file_exists("DDLC.py"))
{
    draw_text(x, y, "DDLC. py = Copiado\nMonika = " + string(monika) + "\nGMS = " + string(GMS) + "\nUnity = " + string(Unity));
}
else
{
    draw_text(x, y, "No copiado");
}
