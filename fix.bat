@echo off
cd /d %~dp0
rmdir /s /q build .dart_tool coverage android\.gradle ios\Flutter\ephemeral linux\flutter\ephemeral macos\Flutter\ephemeral windows\flutter\ephemeral backend\chat_worker\.wrangler backend\audio_transcription_worker\.wrangler 2>nul
del /f /q android\local.properties lib\core\constants\app_strings.dart 2>nul
mkdir .github\workflows 2>nul
mkdir .vscode 2>nul
move /y flutter_ci.yml .github\workflows\ >nul
move /y workers_deploy.yml .github\workflows\ >nul
move /y settings.json .vscode\ >nul
echo Done! Everything is fixed.
pause
