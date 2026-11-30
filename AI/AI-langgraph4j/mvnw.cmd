@REM ----------------------------------------------------------------------------
@REM Licensed to the Apache Software Foundation (ASF) under one
@REM or more contributor license agreements.  See the NOTICE file
@REM distributed with this work for additional information
@REM regarding copyright ownership.  The ASF licenses this file
@REM to you under the Apache License, Version 2.0 (the
@REM "License"); you may not use this file except in compliance
@REM with the License.  You may obtain a copy of the License at
@REM
@REM    https://www.apache.org/licenses/LICENSE-2.0
@REM
@REM Unless required by applicable law or agreed to in writing,
@REM software distributed under the License is distributed on an
@REM "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
@REM KIND, either express or implied.  See the License for the
@REM specific language governing permissions and limitations
@REM under the License.
@REM ----------------------------------------------------------------------------

@REM ----------------------------------------------------------------------------
@REM Maven Wrapper startup script.
@REM Strategy:
@REM   1. Prefer a locally installed Maven (MAVEN_HOME env var, or "mvn" on PATH).
@REM   2. Otherwise download the Maven distribution (version below).
@REM ----------------------------------------------------------------------------

@ECHO OFF
SETLOCAL EnableDelayedExpansion

@REM Maven version to use (must match distributionUrl in maven-wrapper.properties)
SET "MAVEN_VERSION=3.8.9"

@REM ---------------------------------------------------------------------------
@REM Step 1: try locally installed Maven
@REM ---------------------------------------------------------------------------
SET "LOCAL_MAVEN="

@REM 1a. If MAVEN_HOME env var is already set and valid, use it
IF DEFINED MAVEN_HOME (
  IF EXIST "%MAVEN_HOME%\bin\mvn.cmd" SET "LOCAL_MAVEN=%MAVEN_HOME%\bin\mvn.cmd"
)

@REM 1b. Fall back to "mvn" on PATH
IF NOT DEFINED LOCAL_MAVEN (
  where mvn.cmd >nul 2>nul
  IF NOT ERRORLEVEL 1 SET "LOCAL_MAVEN=mvn.cmd"
)

IF DEFINED LOCAL_MAVEN (
  "%LOCAL_MAVEN%" %*
  GOTO :EOF
)

@REM ---------------------------------------------------------------------------
@REM Step 2: no local Maven, download the distribution
@REM ---------------------------------------------------------------------------
IF "%MAVEN_USER_HOME%"=="" SET "MAVEN_USER_HOME=%USERPROFILE%"

SET "DIST_DIR=%MAVEN_USER_HOME%\.m2\wrapper\dists\apache-maven-%MAVEN_VERSION%"
SET "DIST_ZIP=%DIST_DIR%-bin.zip"
SET "DIST_URL=https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/%MAVEN_VERSION%/apache-maven-%MAVEN_VERSION%-bin.zip"

IF NOT EXIST "%DIST_DIR%\bin\mvn.cmd" (
  ECHO Downloading Apache Maven %MAVEN_VERSION%...
  IF NOT EXIST "%MAVEN_USER_HOME%\.m2\wrapper\dists" MKDIR "%MAVEN_USER_HOME%\.m2\wrapper\dists"
  IF NOT EXIST "%DIST_ZIP%" (
    powershell -NoProfile -Command "[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '%DIST_URL%' -OutFile '%DIST_ZIP%'"
    IF ERRORLEVEL 1 (
      ECHO Failed to download Maven distribution 1>&2
      EXIT /B 1
    )
  )
  ECHO Extracting Maven...
  powershell -NoProfile -Command "Expand-Archive -Path '%DIST_ZIP%' -DestinationPath '%MAVEN_USER_HOME%\.m2\wrapper\dists' -Force"
  IF ERRORLEVEL 1 (
    ECHO Failed to extract Maven distribution 1>&2
    EXIT /B 1
  )
)

@REM Run the downloaded Maven
"%DIST_DIR%\bin\mvn.cmd" %*
ENDLOCAL
