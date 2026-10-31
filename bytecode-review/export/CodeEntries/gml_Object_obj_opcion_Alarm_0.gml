activo = 0;
interactive = 0;
if (no_wrong == 0)
{
    if (correcto == 1)
    {
        script = "A_Correct_bt_" + scr;
        script_execute(asset_get_index(script));
        obj_opcion.activo = 0;
        obj_opcion.interactive = 0;
    }
    else
    {
        scr_incorrecto();
    }
}
else
{
    obj_opcion.activo = 0;
    obj_opcion.interactive = 0;
}
if (instance_exists(obj_gf_chibi))
{
    obj_gf_chibi.image_index = 0;
}
