if (set_alarm == 1)
{
    alarm_set(0, 60);
    set_alarm = 0;
}
if (global.quest == "intenta" || global.quest == "divertido")
{
    global.quest = old_quest;
}
