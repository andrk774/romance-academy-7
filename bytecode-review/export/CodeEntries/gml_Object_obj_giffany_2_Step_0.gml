letra = string_upper(global.letra);
if (letra != "?" || letra != "!" || letra != "¡" || letra != "." || letra != "," || letra != " ")
{
    if (letra != old_letra)
    {
        image_index = irandom_range(0, 3);
        old_letra = letra;
    }
}
if (letra == "H" || letra == "M" || letra == "N")
{
    image_index = 0;
}
if (letra == "B" || letra == "P" || letra == "V")
{
    image_index = 2;
}
if (letra == "C" || letra == "S" || letra == "X" || letra == "Y" || letra == "Z")
{
    image_index = 0;
}
if (letra == "A")
{
    image_index = choose(1, 2);
}
if (letra == "E" || letra == "G" || letra == "J" || letra == "K" || letra == "Q" || letra == "T")
{
    image_index = 2;
}
if (letra == "D" || letra == "I" || letra == "L" || letra == "Ñ" || letra == "R" || letra == "T")
{
    image_index = 2;
}
if (letra == "O" || letra == "U")
{
    image_index = 3;
}
if (letra == "F")
{
    image_index = 3;
}
if (letra == "." || letra == " " || letra == ",")
{
    image_index = 0;
}
if (letra == "?" || letra == "!" || letra == "¡")
{
    if (al == 1)
    {
        alarm_set(0, 5);
        al = 0;
    }
}
