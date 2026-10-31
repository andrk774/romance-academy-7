if (obj_giffany_game.image_index != 0)
{
    if (click_count != 2)
    {
        click_count += 1;
    }
    else
    {
        click_count = -50;
        event_user(0);
    }
}
