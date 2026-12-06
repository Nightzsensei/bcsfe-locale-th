#!/data/data/com.termux/files/usr/bin/bash
set -e

echo "========================================="
echo "  กำลังติดตั้ง BCSFE ภาษาไทย (NightzShop)"
echo "========================================="

# 1. ขอสิทธิ์เข้าถึงไฟล์ในเครื่อง
termux-setup-storage || true

# 2. อัปเดตและลง Python + Git
pkg update -y
pkg install -y python git

# 3. ติดตั้ง BCSFE
pip install -U bcsfe

# 4. โหลดไฟล์แปลภาษาไทยจาก Repo ของคุณ
LOCALE_DIR="$HOME/bcsfe-locale-th"
if [ -d "$LOCALE_DIR" ]; then
  git -C "$LOCALE_DIR" pull
else
  git clone https://github.com/Nightzsensei/bcsfe-locale-th.git "$LOCALE_DIR"
fi

# 5. ก๊อปปี้ไฟล์แปลไทยเข้าโฟลเดอร์ของ BCSFE
TARGET_LOCALE="$HOME/.local/share/bcsfe/locales/th"
mkdir -p "$TARGET_LOCALE"
cp -rf "$LOCALE_DIR/files/." "$TARGET_LOCALE/"

# 6. ตั้งค่าให้ BCSFE ใช้ภาษาไทยอัตโนมัติ
CONFIG_DIR="$HOME/.config/bcsfe"
CONFIG_FILE="$CONFIG_DIR/config.yaml"
mkdir -p "$CONFIG_DIR"
if [ -f "$CONFIG_FILE" ]; then
  if grep -q "^locale:" "$CONFIG_FILE"; then
    sed -i 's/^locale:.*/locale: th/' "$CONFIG_FILE"
  else
    echo "locale: th" >> "$CONFIG_FILE"
  fi
else
  echo "locale: th" > "$CONFIG_FILE"
fi

echo "========================================="
echo "  ติดตั้งและตั้งค่าภาษาไทยเสร็จสมบูรณ์!"
echo "  พิมพ์คำสั่ง: bcsfe แล้วกด Enter เพื่อใช้งาน"
echo "========================================="
