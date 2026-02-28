#!/bin/bash

FILE=".github/workflows/03-workflow-runners.yaml"

echo "🔎 Checking workflow file..."

# 1. File exists
if [ ! -f "$FILE" ]; then
  echo "❌ Workflow file not found at $FILE"
  exit 1
fi
echo "✅ Workflow file exists"

# 2. Workflow name
grep -q "name: 03 - Runners de workflow" "$FILE"
if [ $? -ne 0 ]; then
  echo "❌ Workflow name is incorrect"
  exit 1
fi
echo "✅ Workflow name correct"

# 3. push trigger
grep -q "push:" "$FILE"
if [ $? -ne 0 ]; then
  echo "❌ push trigger not found"
  exit 1
fi
echo "✅ push trigger found"

############################################
# UBUNTU JOB
############################################

grep -q "ubuntu-echo:" "$FILE"
if [ $? -ne 0 ]; then
  echo "❌ Job 'ubuntu-echo' not found"
  exit 1
fi
echo "✅ Job ubuntu-echo found"

grep -q "runs-on: ubuntu-latest" "$FILE"
if [ $? -ne 0 ]; then
  echo "❌ ubuntu-echo does not use ubuntu-latest"
  exit 1
fi
echo "✅ ubuntu-echo runner correct"

grep -q "Este trabajo se ejecuta en un Runner de Ubuntu" "$FILE"
if [ $? -ne 0 ]; then
  echo "❌ Ubuntu message not found"
  exit 1
fi
echo "✅ Ubuntu message correct"

############################################
# WINDOWS JOB
############################################

grep -q "windows-echo:" "$FILE"
if [ $? -ne 0 ]; then
  echo "❌ Job 'windows-echo' not found"
  exit 1
fi
echo "✅ Job windows-echo found"

grep -q "runs-on: windows-latest" "$FILE"
if [ $? -ne 0 ]; then
  echo "❌ windows-echo does not use windows-latest"
  exit 1
fi
echo "✅ windows-echo runner correct"

grep -q "Este trabajo se ejecuta en un Runner de Windows" "$FILE"
if [ $? -ne 0 ]; then
  echo "❌ Windows message not found"
  exit 1
fi
echo "✅ Windows message correct"

# Check bash shell explicitly set (important for Windows)
grep -A3 "windows-echo:" "$FILE" | grep -q "shell: bash"
if [ $? -ne 0 ]; then
  echo "❌ Windows job must explicitly define 'shell: bash'"
  exit 1
fi
echo "✅ Windows shell correctly set to bash"

############################################
# MAC JOB
############################################

grep -q "mac-echo:" "$FILE"
if [ $? -ne 0 ]; then
  echo "❌ Job 'mac-echo' not found"
  exit 1
fi
echo "✅ Job mac-echo found"

grep -q "runs-on: macos-latest" "$FILE"
if [ $? -ne 0 ]; then
  echo "❌ mac-echo does not use macos-latest"
  exit 1
fi
echo "✅ mac-echo runner correct"

grep -q "Este trabajo se ejecuta en un Runner MacOS" "$FILE"
if [ $? -ne 0 ]; then
  echo "❌ MacOS message not found"
  exit 1
fi
echo "✅ MacOS message correct"

############################################
# RUNNER_OS VARIABLE CHECK
############################################

grep -q "\$RUNNER_OS" "$FILE"
if [ $? -ne 0 ]; then
  echo "❌ RUNNER_OS variable not used"
  exit 1
fi
echo "✅ RUNNER_OS variable used"

echo "🎉 All checks passed!"
exit 0
