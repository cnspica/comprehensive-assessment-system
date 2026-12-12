@echo off
setlocal
cd /d "%~dp0"

where docker >nul 2>nul
if errorlevel 1 (
  echo 错误：未检测到 Docker，请先安装 Docker Desktop。
  exit /b 1
)

docker compose version >nul 2>nul
if errorlevel 1 (
  echo 错误：当前 Docker 不支持 docker compose，请升级到 Docker Compose v2。
  exit /b 1
)

if "%PORT%"=="" set PORT=4173

echo ==^> 构建并启动 安护评估...
docker compose up -d --build
if errorlevel 1 exit /b 1

echo.
echo [OK] 部署完成
echo    访问地址: http://localhost:%PORT%
echo.
echo 常用命令:
echo    查看日志: docker compose logs -f
echo    停止服务: docker compose down
echo    更新部署: git pull ^&^& deploy.bat
endlocal
