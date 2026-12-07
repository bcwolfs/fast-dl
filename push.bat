@echo off
git init
git add .
git status
choice /c yn /m "is this ok? please check :)"
if errorlevel 2 goto :no
if errorlevel 1 goto :yes

:yes
set "user_input="
set /p "user_input=ok type funny changes: "
git commit -m "%user_input%"
git push
echo =======================================
echo very tuff
echo =======================================
goto :end

:no
cls
echo THEN GET IT RIGHT DUMBASS!!!!
goto :end

:end
pause