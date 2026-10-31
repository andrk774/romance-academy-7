@echo off 

cd C:\Program Files (x86)\Steam\steamapps\common\Doki Doki Literature Club
COPY DDLC.py "%USERPROFILE%\AppData\Local\Academy_of_Romance_7"

cd C:\Program Files (x86)\Steam\steamapps\common\Doki Doki Literature Club\characters
where /q monika.chr
IF ERRORLEVEL 1 (
	mkdir %USERPROFILE%\AppData\Local\Academy_of_Romance_7\DDLC
	cd %USERPROFILE%\AppData\Local\Academy_of_Romance_7\DDLC
	echo 0 > monika.txt 
) ELSE (
	mkdir %USERPROFILE%\AppData\Local\Academy_of_Romance_7\DDLC
	cd %USERPROFILE%\AppData\Local\Academy_of_Romance_7\DDLC
	echo 1 > monika.txt 
)

cd C:\Program Files\GameMaker Studio 2
where /q GameMakerStudio2.ico
IF ERRORLEVEL 1 (
	mkdir %USERPROFILE%\AppData\Local\Academy_of_Romance_7\Programs
	cd %USERPROFILE%\AppData\Local\Academy_of_Romance_7\Programs
	echo 0 > GMS.txt 
) ELSE (
	mkdir %USERPROFILE%\AppData\Local\Academy_of_Romance_7\Programs
	cd %USERPROFILE%\AppData\Local\Academy_of_Romance_7\Programs
	echo 1 > GMS.txt
)

cd C:\Program Files\Unity Hub
where /q "Unity Hub.exe"
IF ERRORLEVEL 1 (
	mkdir %USERPROFILE%\AppData\Local\Academy_of_Romance_7\Programs
	cd %USERPROFILE%\AppData\Local\Academy_of_Romance_7\Programs
	echo 0 > unity.txt 
) ELSE (
	mkdir %USERPROFILE%\AppData\Local\Academy_of_Romance_7\Programs
	cd %USERPROFILE%\AppData\Local\Academy_of_Romance_7\Programs
	echo 1 > unity.txt
)
pause