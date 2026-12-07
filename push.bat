@echo off
git init
git add .
git status
choice /c yn /m "does this seem right?"
if errorlevel 2 goto :no
if errorlevel 1 goto :yes

:yes
git commit -m "hello"
git push
goto :end

:no
echo then GET IT RIGHT DUMBASS!!!!
goto :end

:end
pause