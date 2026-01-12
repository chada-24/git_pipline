@echo off
echo === Building DevOps Application ===

echo Compiling source files...
dir /s /b src\*.java > sources.txt
javac @sources.txt
if errorlevel 1 exit /b 1

echo === Running Tests ===
java -cp src\main\java;src\test\java com.example.HelloDevOpsTest
if errorlevel 1 exit /b 1

echo === Creating JAR ===
jar cfe app.jar com.example.HelloDevOps -C src\main\java .

echo === Running Application ===
java -jar app.jar
