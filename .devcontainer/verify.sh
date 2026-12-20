#!/usr/bin/env bash
# Temporary helper used to verify this dev container end to end inside a Codespace.
# It generates the Flutter app with `flutter create`, builds a debug APK,
# and records the exact command output in verify.log so it can be inspected.
cd /workspaces/flutter-android-dev || cd "$(dirname "$0")/.." || exit 1

OUT=verify.log
: > "$OUT"

run() {
  echo "===== $* =====" >> "$OUT"
  "$@" >> "$OUT" 2>&1
  echo "[exit_code=$?]" >> "$OUT"
  echo >> "$OUT"
}

{
  echo "host: $(uname -a)"
  echo "date: $(date -u)"
  echo "user: $(whoami)"
  echo "flutter bin: $(command -v flutter)"
  echo "java: $(java -version 2>&1 | head -1)"
  echo "ANDROID_HOME=${ANDROID_HOME}  JAVA_HOME=${JAVA_HOME}"
  echo
} >> "$OUT" 2>&1

run flutter --version
run flutter create --project-name flutter_android_dev --org com.example --platforms android .
run flutter build apk --debug
{
  echo "===== ls build/app/outputs/flutter-apk ====="
  ls -la build/app/outputs/flutter-apk/ 2>&1
  echo
  echo "===== apk info ====="
  ls -la build/app/outputs/flutter-apk/app-debug.apk 2>&1
} >> "$OUT" 2>&1

git add -A
git -c user.name="Mostafa Elamary" -c user.email="mostafaelamary@users.noreply.github.com" commit -m "Generate Flutter app with flutter create and verify debug APK build" >> "$OUT" 2>&1
echo "[commit_exit=$?]" >> "$OUT"
git push origin HEAD:main >> "$OUT" 2>&1
echo "[push_exit=$?]" >> "$OUT"
