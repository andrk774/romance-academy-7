draw_self();
if (global.idioma == "RU")
{
    draw_set_font(fnt_num_op_rus);
}
else
{
    draw_set_font(fnt_num_op);
}
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_purple);
draw_text(X1 + 2, Y1, numero);
draw_text(X1 + 3, Y1, numero);
draw_text_ext(X2 + 2, Y2, string_upper(opcion), 20, 235);
draw_text_ext(X2 + 3, Y2, string_upper(opcion), 20, 235);
draw_set_color(c_white);
draw_text(X1, Y1, numero);
draw_text_ext(X2, Y2, string_upper(opcion), 20, 235);
draw_set_color(c_black);
draw_set_valign(fa_top);
draw_set_halign(fa_left);
