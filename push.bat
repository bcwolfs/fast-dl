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
echo =======================================
echo very tuff
echo =======================================
choice /c yn /m "ok now do you wanna copy funy to serber?"
if errorlevel 2 goto :no2
if errorlevel 1 goto :yes2

:no
echo then GET IT RIGHT DUMBASS!!!!
pause

:yes2
xcopy /s "tf" "C:\Users\bruni\Desktop\tf2 server\tf"
echo tuff?
pause

:no2
echo ok bye bye
pause