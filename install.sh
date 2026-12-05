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

# 5. สร้างคำสั่งลัดพิมพ์แค่ bcsfe เพื่อเปิดใช้งาน
echo "========================================="
echo "  ติดตั้งเสร็จสมบูรณ์!"
echo "  ครั้งต่อไปพิมพ์คำสั่ง: bcsfe แล้วกด Enter"
echo "========================================="
