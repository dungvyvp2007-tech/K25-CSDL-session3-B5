-- Nếu là món mới (ví dụ: thêm 2 lốc sữa)
INSERT INTO CART_ITEMS (UserID, ProductID, Quantity, AddedDate)
VALUES (101, 50, 2, GETDATE());

-- Nếu món đã có sẵn (ví dụ: khách bấm thêm 1 lốc nữa)
UPDATE CART_ITEMS
SET Quantity = Quantity + 1, AddedDate = GETDATE()
WHERE UserID = 101 AND ProductID = 50;

SELECT ProductID, Quantity, AddedDate 
FROM CART_ITEMS 
WHERE UserID = 101; -- "Lọc" để không thấy giỏ hàng của người khác

UPDATE CART_ITEMS
SET Quantity = 5 
WHERE UserID = 101 AND ProductID = 50;

DELETE FROM CART_ITEMS 
WHERE UserID = 101 AND ProductID = 50;

-- Dùng DDL để ép kiểu dữ liệu phải dương
ALTER TABLE CART_ITEMS 
ADD CONSTRAINT CHK_Quantity CHECK (Quantity > 0);