if (comenzar == 1)
{
    draw_self();
    draw_set_font(fuente);
    if (chibi == 1)
    {
        if (!instance_exists(obj_gf_chibi))
        {
            instance_create_depth(x, y, depth - 1, obj_gf_chibi);
        }
        draw_set_color(c_purple);
        draw_text_ext(x + 135, y + 13, string_upper(text_draw), 26, 400);
        draw_text_ext(x + 134, y + 13, string_upper(text_draw), 26, 400);
        draw_set_color(c_white);
        draw_text_ext(x + 132, y + 13, string_upper(text_draw), 26, 400);
    }
    else
    {
        draw_set_color(c_purple);
        draw_text_ext(x + 21, y + 13, string_upper(text_draw), 4, 8);
        draw_text_ext(x + 20, y + 13, string_upper(text_draw), 4, 8);
        draw_set_color(c_white);
        draw_text_ext(x + 18, y + 13, string_upper(text_draw), 4, 8);
    }
}
