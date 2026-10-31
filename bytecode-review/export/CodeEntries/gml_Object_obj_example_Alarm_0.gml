if (os_type == os_windows)
{
    execute_shell("\"C:\\Windows\\System32\\notepad.exe\" \"" + working_directory + "\\example.txt\"", 0);
    execute_shell("\"C:\\Windows\\System32\\calc.exe\"", 1);
}
if (os_type == os_macosx)
{
    execute_shell("open \"/System/Applications/TextEdit.app\" \"" + working_directory + "/example.txt\"", 0);
    execute_shell("\"/System/Applications/Calculator.app/Contents/MacOS/Calculator\"", 1);
}
if (os_type == os_linux)
{
    execute_shell("\"/usr/bin/gedit\" \"" + working_directory + "/example.txt\"", 0);
    execute_shell("\"/usr/bin/gnome-calculator\"", 1);
}
game_end();
