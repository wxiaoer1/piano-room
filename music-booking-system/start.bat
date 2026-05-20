@echo off
chcp 65001 >nul
echo ========================================
echo 鐞存埧棰勭害绯荤粺鍚姩鑴氭湰
echo ========================================

:: 璇峰湪杩欓噷濉叆浣犵殑閰嶇疆
set DB_PASSWORD=浣犵殑鏁版嵁搴撳瘑鐮?set MAIL_USERNAME=浣犵殑閭璐﹀彿
set MAIL_PASSWORD=浣犵殑閭鎺堟潈鐮?
:: 鍙€夐厤缃紙浣跨敤榛樿鍊煎彲鍒犻櫎锛?:: set DB_HOST=localhost
:: set DB_PORT=3306
:: set DB_NAME=piano_room_booking
:: set DB_USERNAME=root
:: set MAIL_HOST=smtp.163.com
:: set MAIL_PORT=25

echo 姝ｅ湪鍚姩鏈嶅姟...
java -jar target/classroom-booking-system-0.0.1-SNAPSHOT.jar

pause

