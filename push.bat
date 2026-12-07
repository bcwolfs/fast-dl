@echo off
cd fast-dl
git init
git add .
git status
choice /c yn /m "is this ok?"
if errorlevel 2 goto :no
if errorlevel 1 goto :yes

:yes
set "user_input="
set /p "user_input=ok type what you want then its gonna push: "
git commit -m "%user_input%"
git push
echo very tuff
goto :end

:no
echo then GET IT RIGHT DUMBASS!!!!
goto :end

:end
pause