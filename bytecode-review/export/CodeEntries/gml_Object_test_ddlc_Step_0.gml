if (file_exists("DDLC/monika.txt"))
{
    monikatx = file_text_open_read("DDLC/monika.txt");
    monika = file_text_read_real(monikatx);
    file_text_close(monikatx);
}
if (file_exists("Programs/GMS.txt"))
{
    GMStx = file_text_open_read("Programs/GMS.txt");
    GMS = file_text_read_real(GMStx);
    file_text_close(GMStx);
}
if (file_exists("Programs/unity.txt"))
{
    Unitytx = file_text_open_read("Programs/unity.txt");
    Unity = file_text_read_real(Unitytx);
    file_text_close(Unitytx);
}
