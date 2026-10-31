draw_self();
if (global.idioma != "RU")
{
    draw_set_font(fnt_Textbox);
}
else
{
    draw_set_font(fnt_Textbox_ru);
}
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_purple);
draw_text(x + (92 * image_xscale) + 3, y + 135, confirmacion);
draw_text_transformed(x + (92 * image_xscale) + 5, y - 25, string_upper(nombre), 1.5, 1.5, 0);
draw_text_transformed(x + (92 * image_xscale) + 5, y + (18 * image_yscale) + 2, string_upper(Text) + digit, 3, 3, 0);
draw_set_color(c_white);
draw_text(x + (92 * image_xscale), y + 135, confirmacion);
draw_text_transformed(x + (92 * image_xscale), y - 25, string_upper(nombre), 1.5, 1.5, 0);
draw_text_transformed(x + (92 * image_xscale), y + (18 * image_yscale) + 2, string_upper(Text) + digit, 3, 3, 0);
