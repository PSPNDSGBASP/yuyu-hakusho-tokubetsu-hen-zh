@echo off
chcp 65001 > nul
REM 打補丁工具（《幽遊白書 特別編》漢化）
REM 需要 Python 3。請將「原版.sfc」放喺呢個目錄。
setlocal

echo.
echo   === 幽遊白書 特別編 漢化補丁工具 ===
echo.
echo   請先將乾淨日版 ROM 改名做 yuyu_hakusho_tokubetsu_hen_jp.sfc 放喺呢個目錄。
echo   （大小必須係 2,097,152 bytes，CRC32 = 535cccac）
echo.

if not exist "yuyu_hakusho_tokubetsu_hen_jp.sfc" (
  echo   [錯誤] 搵唔到 yuyu_hakusho_tokubetsu_hen_jp.sfc
  pause
  exit /b 1
)

echo   選擇語言：
echo     1 = 繁體中文 (ZH-TW v1.6)
echo     2 = 简体中文 (ZH-CN v1.6)
echo     3 = 粵語香港 (ZH-HK v1.8)
echo.
set /p choice="  選擇 [1-3]: "

if "%choice%"=="1" set PATCH=Yu_Yu_Hakusho_Tokubetsu_Hen_ZH-TW_v1.6.ips&set OUT=yuyu_hakusho_tw.sfc
if "%choice%"=="2" set PATCH=Yu_Yu_Hakusho_Tokubetsu_Hen_ZH-CN_v1.6.ips&set OUT=yuyu_hakusho_cn.sfc
if "%choice%"=="3" set PATCH=Yu_Yu_Hakusho_Tokubetsu_Hen_ZH-HK_v1.8.ips&set OUT=yuyu_hakusho_hk.sfc

if "%PATCH%"=="" (
  echo   [錯誤] 選擇無效
  pause
  exit /b 1
)

echo.
python ips_tool.py apply "yuyu_hakusho_tokubetsu_hen_jp.sfc" "%PATCH%" "%OUT%"
if errorlevel 1 (
  echo   [錯誤] 打補丁失敗
  pause
  exit /b 1
)

echo.
echo   完成！漢化 ROM 已經喺 %OUT%
echo.
pause
