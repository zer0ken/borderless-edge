@echo off
echo ================================
echo Special Character Tests
echo ================================
echo.

echo Test 1: Ampersand (^&)
echo URL: "https://youtu.be/test?list=123&t=456"
call borderless-edge.bat "https://youtu.be/test?list=123&t=456"
if %errorlevel% equ 0 (echo [PASS]) else (echo [FAIL])
echo.

echo Test 2: Pipe (^|)
echo URL: "https://example.com?filter=test|value"
call borderless-edge.bat "https://example.com?filter=test|value"
if %errorlevel% equ 0 (echo [PASS]) else (echo [FAIL])
echo.

echo Test 3: Semicolon (;)
echo URL: "https://example.com?a=1;b=2"
call borderless-edge.bat "https://example.com?a=1;b=2"
if %errorlevel% equ 0 (echo [PASS]) else (echo [FAIL])
echo.

echo Test 4: Percent (%%)
echo URL: "https://example.com?discount=50%%"
call borderless-edge.bat "https://example.com?discount=50%%"
if %errorlevel% equ 0 (echo [PASS]) else (echo [FAIL])
echo.

echo Test 5: Parentheses ()
echo URL: "https://example.com?func=(test)"
call borderless-edge.bat "https://example.com?func=(test)"
if %errorlevel% equ 0 (echo [PASS]) else (echo [FAIL])
echo.

echo Test 6: Caret (^^)
echo URL: "https://example.com?exp=2^^3"
call borderless-edge.bat "https://example.com?exp=2^^3"
if %errorlevel% equ 0 (echo [PASS]) else (echo [FAIL])
echo.

echo Test 7: Multiple special chars
echo URL: "https://youtu.be/video?list=PL123&t=456&feature=share"
call borderless-edge.bat "https://youtu.be/video?list=PL123&t=456&feature=share"
if %errorlevel% equ 0 (echo [PASS]) else (echo [FAIL])
echo.

echo ================================
echo All tests completed!
echo ================================
