# 🛒 Smart Vending Machine System

ระบบจัดการตู้จำหน่ายสินค้าอัจฉริยะ (Smart Vending Machine) แบบครบวงจร ที่ผสานการทำงานระหว่างฮาร์ดแวร์ตู้ขายสินค้าและซอฟต์แวร์การจัดการหลังบ้าน รองรับการซื้อสินค้าหลายรายการในบิลเดียว (Shopping Cart) มีระบบติดตามสถานะการจ่ายเงินแบบเรียลไทม์ และโครงสร้างฐานข้อมูลที่รองรับการขยายสาขาในอนาคต

---

## 🛠️ เทคโนโลยีและเครื่องมือที่ใช้ (Tech Stack & Tools)

| หมวดหมู่ | เทคโนโลยีที่ใช้ |
| :--- | :--- |
| **Frontend (หน้าบ้าน)** | React.js / Vue.js, Tailwind CSS |
| **Backend (หลังบ้าน)** | Node.js, Express.js |
| **Database (ฐานข้อมูล)** | Microsoft SQL Server (T-SQL) |
| **Hardware / IoT** | Raspberry Pi, ESP32, MQTT Protocol |
| **Infrastructure** | Docker, Nginx |
| **Design & Docs** | Figma (UI/UX), Draw.io (ER-Diagram) |

---

## ✨ ฟีเจอร์หลักของระบบ (Key Features)

### 👤 สำหรับลูกค้าผู้ใช้งาน (Customer)
* **Multi-item Order (ระบบตะกร้า):** สามารถเลือกสินค้าหลายชิ้น และจ่ายเงินรวมในบิลเดียวได้
* **Cashless Payment:** รองรับการชำระเงินผ่าน PromptPay QR Code และ e-Wallet
* **Real-time Status:** หน้าจอแสดงสถานะการสั่งซื้อแบบเรียลไทม์ (กำลังเตรียมสินค้า -> รอรับสินค้า -> สำเร็จ)
* **Member System:** ระบบสมาชิกสำหรับสะสมแต้มและเก็บยอดเงินใน Wallet

### 👨‍💻 สำหรับผู้ดูแลระบบ (Admin)
* **Dashboard & Report:** สรุปยอดขายรายวัน/รายเดือน และรายงานสินค้ายอดฮิต
* **Inventory Tracking:** ตรวจสอบสต๊อกสินค้าคงเหลือในแต่ละช่อง (Slot) ของตู้แบบเรียลไทม์
* **Machine Management:** จัดการข้อมูลตู้สาขาต่างๆ และตรวจสอบอุณหภูมิ/สถานะของตู้

---

## 📖 คู่มือการใช้งาน (User Manual)

### การสั่งซื้อสินค้าหน้าตู้
1. กดที่หน้าจอเพื่อเริ่มต้นใช้งาน และเลือกหมวดหมู่สินค้า
2. กดปุ่ม `+` เพื่อเพิ่มสินค้าที่ต้องการลงในตะกร้า
3. ตรวจสอบรายการสินค้าและกดปุ่ม `ชำระเงิน`
4. ใช้แอปพลิเคชันธนาคารสแกน QR Code บนหน้าจอ
5. รอรับสินค้าที่ช่องรับของด้านล่าง

---

## 🗄️ โครงสร้างฐานข้อมูล (Database Architecture)

ระบบฐานข้อมูลถูกออกแบบในระดับ 3NF เพื่อลดความซ้ำซ้อน ประกอบด้วย 12 ตารางหลัก:
* **Master Data:** `Customer`, `Product`, `Product_Category`, `Machine_Model`, `Location`
* **Transaction:** `[Order]`, `Order_Item` (รองรับระบบตะกร้าสินค้า)
* **Inventory:** `Machine`, `Slot` (อ้างอิงพิกัดช่องจ่ายของและสต๊อก)
* **Status Tracking:** `Payment_Method`, `Order_Status`, `Payment_Status`

---

## 👥 สมาชิกผู้จัดทำโครงงาน (Team Members)

| รหัสนักศึกษา | ชื่อ - นามสกุล | หน้าที่รับผิดชอบ | GitHub |
| :--- | :--- | :--- | :--- |
| 67093607 | นายปฏิพัทธ์ สุจริต | Database Design & Implementation | [@patipatsuj-beep](https://github.com/patipatsuj-beep) |
| 67093412 | ธนกฤษ มุ่งอ้อมกลาง | UX/UI Design (Figma) | - |
| 67136810 | สุทธดา งามประเสริฐ | Wireframe & System Testing | - |
| 67105560 | อัยการ สิมลี | Raspberry Pi / Hardware | - |
| 67170789 | สิทธิพร จันทร์รักษา | Frontend Developer | - |

---

## 🚀 ขั้นตอนการติดตั้งและรันระบบ (Installation Guide)

### 📌 สิ่งที่ต้องมี (Prerequisites)
- Node.js (v18 ขึ้นไป)
- Microsoft SQL Server
- Docker Desktop (ทางเลือก)

### ⚙️ 1. การติดตั้งฐานข้อมูล (Database Setup)
1. เปิด SSMS (SQL Server Management Studio)
2. นำไฟล์สคริปต์ `database_master_script.sql` ไปรันเพื่อสร้างตารางและ Mock Data

### 🖥️ 2. การรันเซิร์ฟเวอร์หลังบ้าน (Backend Setup)
```bash
# โคลนโปรเจกต์
git clone [https://github.com/patipatsuj-beep/Smart-Vending-Machine.git](https://github.com/patipatsuj-beep/Smart-Vending-Machine.git)

# เข้าสู่โฟลเดอร์ Backend
cd backend

# ติดตั้ง Dependencies
npm install

# รันเซิร์ฟเวอร์
npm run dev

📱 3. การรันหน้าเว็บแอปพลิเคชัน (Frontend Setup)
# เข้าสู่โฟลเดอร์ Frontend
cd frontend

# ติดตั้ง Dependencies
npm install

# รันหน้าเว็บ
npm start
