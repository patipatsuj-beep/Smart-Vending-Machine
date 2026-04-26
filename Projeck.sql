-- ขั้นตอนที่ 1: สร้างตารางหลัก (Master / Lookup Tables)

-- 1. ตารางข้อมูลลูกค้า
CREATE TABLE Customer (
    customer_id VARCHAR(10) PRIMARY KEY,
    phone_number VARCHAR(10),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    wallet_balance DECIMAL(8,2) DEFAULT 0.00
);

-- 2. ตารางประเภทสินค้า
CREATE TABLE Product_Category (
    category_id INT IDENTITY(1,1) PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL
);

-- 3. ตารางรุ่นของตู้
CREATE TABLE Machine_Model (
    model_id VARCHAR(7) PRIMARY KEY,
    model_name VARCHAR(50) NOT NULL
);

-- 4. ตารางสถานที่ตั้ง
CREATE TABLE Location (
    location_id VARCHAR(7) PRIMARY KEY,
    location_name VARCHAR(100) NOT NULL,
    zone VARCHAR(50)
);

-- 5. ตารางวิธีการชำระเงิน
CREATE TABLE Payment_Method (
    payment_method_id INT IDENTITY(1,1) PRIMARY KEY,
    method_name VARCHAR(50) NOT NULL
);

-- 6. ตารางสถานะคำสั่งซื้อ
CREATE TABLE Order_Status (
    order_status_id INT IDENTITY(1,1) PRIMARY KEY,
    status_name VARCHAR(50) NOT NULL
);

-- 7. ตารางสถานะการจ่ายเงิน
CREATE TABLE Payment_Status (
    payment_status_id INT IDENTITY(1,1) PRIMARY KEY,
    status_name VARCHAR(50) NOT NULL
);


-- ขั้นตอนที่ 2: สร้างตารางที่มีการอ้างอิง Foreign Key (Level 1)


-- 8. ตารางสินค้า
CREATE TABLE Product (
    product_id VARCHAR(8) PRIMARY KEY,
    category_id INT,
    product_name VARCHAR(100) NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Product_Category(category_id)
);

-- 9. ตารางข้อมูลตู้
CREATE TABLE Machine (
    machine_id VARCHAR(7) PRIMARY KEY,
    model_id VARCHAR(7),
    location_id VARCHAR(7),
    install_date DATE,
    current_temp FLOAT,
    FOREIGN KEY (model_id) REFERENCES Machine_Model(model_id),
    FOREIGN KEY (location_id) REFERENCES Location(location_id)
);


-- ขั้นตอนที่ 3: สร้างตารางธุรกรรมที่มีความสัมพันธ์ซับซ้อน (Level 2 & 3)


-- 10. ตารางช่องจ่ายสินค้าในตู้ (Inventory)
CREATE TABLE Slot (
    slot_id INT IDENTITY(1,1) PRIMARY KEY,
    machine_id VARCHAR(7),
    product_id VARCHAR(8),
    slot_code VARCHAR(10) NOT NULL,
    price DECIMAL(8,2) NOT NULL,
    stock_qty INT DEFAULT 0,
    FOREIGN KEY (machine_id) REFERENCES Machine(machine_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

-- 11. ตารางคำสั่งซื้อ (Order)
-- หมายเหตุ: ใช้ชื่อ [Order] เพราะคำว่า Order เป็นคำสงวนใน SQL
CREATE TABLE [Order] (
    order_id VARCHAR(15) PRIMARY KEY,
    customer_id VARCHAR(10) NULL, -- อนุญาตให้เป็น NULL ได้กรณีลูกค้าไม่ได้สมัครสมาชิก
    machine_id VARCHAR(7),
    order_datetime DATETIME DEFAULT GETDATE(),
    payment_method_id INT,
    payment_status_id INT,
    order_status_id INT,
    total_amount DECIMAL(8,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (machine_id) REFERENCES Machine(machine_id),
    FOREIGN KEY (payment_method_id) REFERENCES Payment_Method(payment_method_id),
    FOREIGN KEY (payment_status_id) REFERENCES Payment_Status(payment_status_id),
    FOREIGN KEY (order_status_id) REFERENCES Order_Status(order_status_id)
);

-- 12. ตารางรายการสินค้าในคำสั่งซื้อ (Order Item)
CREATE TABLE Order_Item (
    order_item_id INT IDENTITY(1,1) PRIMARY KEY,
    order_id VARCHAR(15),
    product_id VARCHAR(8),
    slot_id INT,
    quantity INT NOT NULL,
    unit_price DECIMAL(8,2) NOT NULL,
    subtotal DECIMAL(8,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES [Order](order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id),
    FOREIGN KEY (slot_id) REFERENCES Slot(slot_id)
);










-- ขั้นตอนที่ 1: เพิ่มข้อมูลตารางหลัก (Master Tables)


-- 1. เพิ่มข้อมูลลูกค้า (Customer)
INSERT INTO Customer (customer_id, phone_number, first_name, last_name, wallet_balance)
VALUES 
('CUS-000001', '0812345678', 'สมชาย', 'ใจดี', 150.00),
('CUS-000002', '0898765432', 'สมหญิง', 'รักเรียน', 50.00);

SELECT * FROM Customer;

-- 1. ลบข้อมูลที่เป็น ???? ออกไปก่อน
DELETE FROM Customer;

-- 2. ปรับแก้คอลัมน์ชื่อและนามสกุลให้เป็น NVARCHAR (รองรับภาษาไทย)
ALTER TABLE Customer ALTER COLUMN first_name NVARCHAR(50);
ALTER TABLE Customer ALTER COLUMN last_name NVARCHAR(50);

-- 3. เพิ่มข้อมูลเข้าไปใหม่ (สังเกตว่ามีตัว N นำหน้าข้อความภาษาไทย)
INSERT INTO Customer (customer_id, phone_number, first_name, last_name, wallet_balance)
VALUES 
('CUS-000001', '0812345678', N'สมชาย', N'ใจดี', 150.00),
('CUS-000002', '0898765432', N'สมหญิง', N'รักเรียน', 50.00);

-- 4. เรียกดูข้อมูลอีกรอบ
SELECT * FROM Customer;



-- 2. เพิ่มข้อมูลประเภทสินค้า (Product_Category)
-- หมายเหตุ: ใช้ IDENTITY(1,1) ระบบจะรันเลข 1, 2, 3 ให้เอง ไม่ต้องใส่ category_id
INSERT INTO Product_Category (category_name)
VALUES 
(N'เครื่องเขียน'),
(N'อุปกรณ์ไอที'),
(N'สมุดและกระดาษ');

SELECT * FROM Product_Category;

-- 1. ลบข้อมูลที่เป็น ???? ออกไปก่อน
DELETE FROM Product_Category;

-- 2. ปรับแก้คอลัมน์ให้เป็น NVARCHAR (รองรับภาษาไทย)
ALTER TABLE Product_Category ALTER COLUMN category_name NVARCHAR(50) NOT NULL;

-- 3. เพิ่มข้อมูลเข้าไปใหม่ (ใช้ตัว N นำหน้าเหมือนเดิม ถูกต้องแล้วครับ)
INSERT INTO Product_Category (category_name)
VALUES 
(N'เครื่องเขียน'),
(N'อุปกรณ์ไอที'),
(N'สมุดและกระดาษ');

-- 4. เรียกดูข้อมูลอีกรอบ
SELECT * FROM Product_Category;





-- อัปเกรดตารางรุ่นของตู้
ALTER TABLE Machine_Model ALTER COLUMN model_name NVARCHAR(50) NOT NULL;

-- อัปเกรดตารางสถานที่ตั้ง
ALTER TABLE Location ALTER COLUMN location_name NVARCHAR(100) NOT NULL;
ALTER TABLE Location ALTER COLUMN zone NVARCHAR(50);

-- อัปเกรดตารางวิธีการชำระเงินและสถานะต่างๆ
ALTER TABLE Payment_Method ALTER COLUMN method_name NVARCHAR(50) NOT NULL;
ALTER TABLE Order_Status ALTER COLUMN status_name NVARCHAR(50) NOT NULL;
ALTER TABLE Payment_Status ALTER COLUMN status_name NVARCHAR(50) NOT NULL;

-- อัปเกรดตารางสินค้า
ALTER TABLE Product ALTER COLUMN product_name NVARCHAR(100) NOT NULL;





-- 3. เพิ่มข้อมูลรุ่นของตู้ (Machine_Model)
INSERT INTO Machine_Model (model_id, model_name)
VALUES 
('MDL-001', 'Smart Vendor V1 (50 Slots)'),
('MDL-002', 'Smart Vendor Mini (20 Slots)');

SELECT * FROM Machine_Model;





-- 4. เพิ่มข้อมูลสถานที่ตั้ง (Location)
INSERT INTO Location (location_id, location_name, zone)
VALUES 
('LOC-001', 'อาคาร 11 (คณะเทคโนโลยีสารสนเทศ)', 'ชั้น 1 หน้าห้องสมุด'),
('LOC-002', 'อาคาร 11 (คณะเทคโนโลยีสารสนเทศ)', 'ชั้น 3 โซนพักผ่อน');

SELECT * FROM Location;

-- 1. ลบข้อมูลที่พังออกไปก่อน
DELETE FROM Location;

-- 2. เพิ่มข้อมูลใหม่ (รอบนี้มี N นำหน้าภาษาไทยแล้ว)
INSERT INTO Location (location_id, location_name, zone)
VALUES 
('LOC-001', N'อาคาร 11 (คณะเทคโนโลยีสารสนเทศ)', N'ชั้น 1 หน้าห้องสมุด'),
('LOC-002', N'อาคาร 11 (คณะเทคโนโลยีสารสนเทศ)', N'ชั้น 3 โซนพักผ่อน');

-- 3. เรียกดูข้อมูลอีกรอบ
SELECT * FROM Location;





-- 5. เพิ่มข้อมูลวิธีการชำระเงิน (Payment_Method)
INSERT INTO Payment_Method (method_name)
VALUES 
('PromptPay QR'),
('TrueMoney Wallet'),
('Credit/Debit Card');

SELECT * FROM Payment_Method;





-- 6. เพิ่มข้อมูลสถานะคำสั่งซื้อ (Order_Status)
INSERT INTO Order_Status (status_name)
VALUES 
('รอรับสินค้า'),
('รับสินค้าสำเร็จ'),
('ยกเลิก/จ่ายของไม่สำเร็จ');

SELECT * FROM Order_Status

-- 1. ลบข้อมูลที่เป็น ???? ออกไปก่อน
DELETE FROM Order_Status;

-- 2. เพิ่มข้อมูลใหม่ (รอบนี้ใส่ N นำหน้าแล้วครับ)
INSERT INTO Order_Status (status_name)
VALUES 
(N'รอรับสินค้า'),
(N'รับสินค้าสำเร็จ'),
(N'ยกเลิก/จ่ายของไม่สำเร็จ');

-- 3. เรียกดูข้อมูลอีกรอบ
SELECT * FROM Order_Status;





-- 7. เพิ่มข้อมูลสถานะการจ่ายเงิน (Payment_Status)
INSERT INTO Payment_Status (status_name)
VALUES 
(N'รอชำระเงิน'),
(N'ชำระเงินสำเร็จ'),
(N'คืนเงิน (Refund)');

SELECT * FROM Payment_Status


-- ขั้นตอนที่ 2: เพิ่มข้อมูลตารางที่มี Foreign Key (Level 1)


-- 8. เพิ่มข้อมูลสินค้า (Product)
-- อ้างอิง category_id: 1=เครื่องเขียน, 2=อุปกรณ์ไอที, 3=สมุด
INSERT INTO Product (product_id, category_id, product_name)
VALUES 
(N'PRD-0001', 1, N'ปากกาลูกลื่นสีน้ำเงิน 0.5'),
(N'PRD-0002', 1, N'ยางลบดินสอ Pentel'),
(N'PRD-0003', 3, N'สมุดจดบันทึก A5 มีเส้น'),
(N'PRD-0004', 2, N'แฟลชไดร์ฟ 32GB');

SELECT * FROM Product

-- 1. ลบข้อมูลประเภทสินค้าออกก่อน
DELETE FROM Product_Category;

-- 2. คำสั่งพระเอก! รีเซ็ตตัวนับเลข (Identity) ให้กลับไปเริ่มที่ 0 (เพื่อให้ตัวแรกที่แอดเข้ามาเป็น 1)
DBCC CHECKIDENT ('Product_Category', RESEED, 0);

-- 3. เพิ่มข้อมูลประเภทสินค้าเข้าไปใหม่
INSERT INTO Product_Category (category_name)
VALUES 
(N'เครื่องเขียน'),
(N'อุปกรณ์ไอที'),
(N'สมุดและกระดาษ');

-- 4. ขอดูผลลัพธ์เพื่อความชัวร์
SELECT * FROM Product_Category;





-- 9. เพิ่มข้อมูลตู้จำหน่ายสินค้า (Machine)
INSERT INTO Machine (machine_id, model_id, location_id, install_date, current_temp)
VALUES 
('MAC-001', 'MDL-001', 'LOC-001', '2026-04-01', 25.5),
('MAC-002', 'MDL-002', 'LOC-002', '2026-04-10', 26.0);

SELECT * FROM Machine;


-- ขั้นตอนที่ 3: เพิ่มข้อมูลช่องบรรจุสินค้าและการซื้อขาย (Level 2 & 3)


-- 10. เพิ่มข้อมูลช่องจ่ายสินค้าในตู้ (Slot)
-- นำสินค้าไปใส่ในช่องต่างๆ ของตู้ MAC-001
INSERT INTO Slot (machine_id, product_id, slot_code, price, stock_qty)
VALUES 
('MAC-001', 'PRD-0001', 'A1', 15.00, 20), -- ปากกาน้ำเงิน ช่อง A1
('MAC-001', 'PRD-0002', 'A2', 10.00, 15), -- ยางลบ ช่อง A2
('MAC-001', 'PRD-0003', 'B1', 25.00, 10); -- สมุด ช่อง B1

SELECT * FROM Slot;





-- 11. เพิ่มข้อมูลคำสั่งซื้อ (Order)
-- จำลองว่านายสมชาย (CUS-000001) มาซื้อของที่ตู้ MAC-001
INSERT INTO [Order] (order_id, customer_id, machine_id, order_datetime, payment_method_id, payment_status_id, order_status_id, total_amount)
VALUES 
('ORD-260416-0001', 'CUS-000001', 'MAC-001', '2026-04-16 14:30:00', 1, 2, 2, 45.00); 
-- จ่ายผ่าน PromptPay (1), จ่ายสำเร็จ (2), รับของแล้ว (2), ยอดรวม 45 บาท

-- 1. ลบข้อมูลสถานะออเดอร์ออกก่อน
DELETE FROM Order_Status;

-- 2. รีเซ็ตตัวนับเลข (Identity) ให้กลับไปเริ่มที่ 0
DBCC CHECKIDENT ('Order_Status', RESEED, 0);

-- 3. เพิ่มข้อมูลเข้าไปใหม่ (พร้อม N นำหน้า)
INSERT INTO Order_Status (status_name)
VALUES 
(N'รอรับสินค้า'),
(N'รับสินค้าสำเร็จ'),
(N'ยกเลิก/จ่ายของไม่สำเร็จ');

SELECT * FROM [Order];





-- 12. เพิ่มข้อมูลรายการสินค้าในคำสั่งซื้อ (Order_Item)
-- บิล ORD-260416-0001 ซื้อปากกา 1 แท่ง และ สมุด 1 เล่ม
INSERT INTO Order_Item (order_id, product_id, slot_id, quantity, unit_price, subtotal)
VALUES 
('ORD-260416-0001', 'PRD-0001', 1, 1, 15.00, 15.00), -- ซื้อปากกาจากช่อง 1 (A1)
('ORD-260416-0001', 'PRD-0003', 3, 1, 25.00, 25.00); -- ซื้อสมุดจากช่อง 3 (B1)

-- 1. สร้างหัวบิลก่อน (สำคัญมาก: ต้องมีตะกร้าก่อน ถึงจะเอาของใส่ตะกร้าได้)
INSERT INTO [Order] (order_id, customer_id, machine_id, order_datetime, payment_method_id, payment_status_id, order_status_id, total_amount)
VALUES 
('ORD-260416-0001', 'CUS-000001', 'MAC-001', '2026-04-16 14:30:00', 1, 2, 2, 45.00); 

-- 2. ค่อยเพิ่มรายการสินค้าเข้าไปในบิลนั้น
INSERT INTO Order_Item (order_id, product_id, slot_id, quan('ORD-260416-0001', 'PRD-0003', 3, 1, 25.00, 25.00); -- ซื้อสมุดจากช่อง 3 (B1)
tity, unit_price, subtotal)
VALUES 
('ORD-260416-0001', 'PRD-0001', 1, 1, 15.00, 15.00), -- ซื้อปากกาจากช่อง 1 (A1)

-- 3. ดูผลลัพธ์ความสำเร็จ!
SELECT * FROM [Order];
SELECT * FROM Order_Item;