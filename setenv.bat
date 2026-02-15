@echo off
REM Tomcat 环境变量配置
REM 禁用 JMX 远程监控以避免端口 1099 冲突

set "CATALINA_OPTS=%CATALINA_OPTS% -Dcom.sun.management.jmxremote=false"

echo Tomcat 环境变量已设置（JMX 已禁用）
