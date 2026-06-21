SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[Items](
	[ItemNo] [int] NOT NULL,
	[Name] [varchar](10) NULL,
	[Price] [int] NULL,
	[Quantity in Store] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[ItemNo] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING OFF
GO
INSERT [dbo].[Items] ([ItemNo], [Name], [Price], [Quantity in Store]) VALUES (100, N'A', 1000, 100)
INSERT [dbo].[Items] ([ItemNo], [Name], [Price], [Quantity in Store]) VALUES (200, N'B', 2000, 50)
INSERT [dbo].[Items] ([ItemNo], [Name], [Price], [Quantity in Store]) VALUES (300, N'C', 3000, 60)
INSERT [dbo].[Items] ([ItemNo], [Name], [Price], [Quantity in Store]) VALUES (400, N'D', 6000, 400)
/****** Object:  Table [dbo].[Courses]    Script Date: 02/17/2017 13:04:02 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[Customers](
	[CustomerNo] [varchar](2) NOT NULL,
	[Name] [varchar](30) NULL,
	[City] [varchar](3) NULL,
	[Phone] [varchar](11) NULL,
PRIMARY KEY CLUSTERED 
(
	[CustomerNo] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING OFF
GO
INSERT [dbo].[Customers] ([CustomerNo], [Name], [City], [Phone]) VALUES (N'C1', N'AHMED ALI', N'LHR', N'111111')
INSERT [dbo].[Customers] ([CustomerNo], [Name], [City], [Phone]) VALUES (N'C2', N'ALI', N'LHR', N'222222')
INSERT [dbo].[Customers] ([CustomerNo], [Name], [City], [Phone]) VALUES (N'C3', N'AYESHA', N'LHR', N'333333')
INSERT [dbo].[Customers] ([CustomerNo], [Name], [City], [Phone]) VALUES (N'C4', N'BILAL', N'KHI', N'444444')
INSERT [dbo].[Customers] ([CustomerNo], [Name], [City], [Phone]) VALUES (N'C5', N'SADAF', N'KHI', N'555555')
INSERT [dbo].[Customers] ([CustomerNo], [Name], [City], [Phone]) VALUES (N'C6', N'FARAH', N'ISL', NULL)
/****** Object:  Table [dbo].[Order]    Script Date: 02/17/2017 13:04:03 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[Order](
	[OrderNo] [int] NOT NULL,
	[CustomerNo] [varchar](2) NULL,
	[Date] [date] NULL,
	[Total_Items_Ordered] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[OrderNo] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING OFF
GO
INSERT [dbo].[Order] ([OrderNo], [CustomerNo], [Date], [Total_Items_Ordered]) VALUES (1, N'C1', CAST(0x7F360B00 AS Date), 30)
INSERT [dbo].[Order] ([OrderNo], [CustomerNo], [Date], [Total_Items_Ordered]) VALUES (2, N'C3', CAST(0x2A3C0B00 AS Date), 5)
INSERT [dbo].[Order] ([OrderNo], [CustomerNo], [Date], [Total_Items_Ordered]) VALUES (3, N'C3', CAST(0x493C0B00 AS Date), 20)
INSERT [dbo].[Order] ([OrderNo], [CustomerNo], [Date], [Total_Items_Ordered]) VALUES (4, N'C4', CAST(0x4A3C0B00 AS Date), 15)
/****** Object:  Table [dbo].[OrderDetails]    Script Date: 02/17/2017 13:04:03 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[OrderDetails](
	[OrderNo] [int] NOT NULL,
	[ItemNo] [int] NOT NULL,
	[Quantity] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[OrderNo] ASC,
	[ItemNo] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
INSERT [dbo].[OrderDetails] ([OrderNo], [ItemNo], [Quantity]) VALUES (1, 200, 20)
INSERT [dbo].[OrderDetails] ([OrderNo], [ItemNo], [Quantity]) VALUES (1, 400, 10)
INSERT [dbo].[OrderDetails] ([OrderNo], [ItemNo], [Quantity]) VALUES (2, 200, 5)
INSERT [dbo].[OrderDetails] ([OrderNo], [ItemNo], [Quantity]) VALUES (3, 200, 60)

GO
/****** Object:  ForeignKey [FK__OrderDeta__ItemN__4316F928]    Script Date: 02/03/2017 13:55:38 ******/
ALTER TABLE [dbo].[OrderDetails]  WITH CHECK ADD FOREIGN KEY([ItemNo])
REFERENCES [dbo].[Items] ([ItemNo])
GO
/****** Object:  ForeignKey [FK__OrderDeta__Order__4222D4EF]    Script Date: 02/03/2017 13:55:38 ******/
ALTER TABLE [dbo].[OrderDetails]  WITH CHECK ADD FOREIGN KEY([OrderNo])
REFERENCES [dbo].[Order] ([OrderNo])
GO







--QUESTION 1
CREATE PROCEDURE InsertOrderDetail
    @OrderNo INT,
    @ItemNo INT,
    @Quantity INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @QuantityInStore INT;

    -- Check current quantity in store for the specified item
    SELECT @QuantityInStore = [Quantity in Store]
    FROM Items
    WHERE ItemNo = @ItemNo;

    -- Check if enough quantity is present in store
    IF @QuantityInStore < @Quantity
    BEGIN
        -- Not enough quantity in store
        PRINT 'Only ' + CAST(@QuantityInStore AS VARCHAR(10)) + ' is present, which is less than your required quantity.';
    END
    ELSE
    BEGIN
        -- Enough quantity in store, proceed to insert order detail and update quantity
        BEGIN TRANSACTION;
        
        -- Insert order detail
        INSERT INTO OrderDetails (OrderNo, ItemNo, Quantity)
        VALUES (@OrderNo, @ItemNo, @Quantity);

        -- Update quantity in store
        UPDATE Items
        SET [Quantity in Store] = [Quantity in Store] - @Quantity
        WHERE ItemNo = @ItemNo;

        COMMIT TRANSACTION;

        PRINT 'Order detail inserted successfully.';
    END
END;

exec InsertOrderDetail 10,20,30;



--QUESTION 2

CREATE PROCEDURE CustomerSignUp
    @CustomerNo VARCHAR(10),
    @Name VARCHAR(30),
    @City VARCHAR(30),
    @Phone VARCHAR(11),
    @Flag INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    -- Check Rule 1: CustomerNo should be unique
    IF EXISTS (SELECT 1 FROM Customers WHERE CustomerNo = @CustomerNo)
    BEGIN
        SET @Flag = 1; -- Flag 1 indicates violation of CustomerNo uniqueness rule
        RETURN;
    END

    -- Check Rule 2: City cannot be null
    IF @City IS NULL
    BEGIN
        SET @Flag = 2; -- Flag 2 indicates violation of City not being null rule
        RETURN;
    END

    -- Check Rule 3: Phone number should be exactly 6 digits
    IF LEN(@Phone) <> 6
    BEGIN
        SET @Flag = 3; -- Flag 3 indicates violation of Phone number length rule
        RETURN;
    END

    -- All rules satisfied, insert the new customer record
    INSERT INTO Customers (CustomerNo, Name, City, Phone)
    VALUES (@CustomerNo, @Name, @City, @Phone);

    -- Return success flag (0 indicates successful signup)
    SET @Flag = 0;
END;


DECLARE @Flag INT;

-- Execute the stored procedure with sample input values
EXEC CustomerSignUp
    @CustomerNo = '420',
    @Name = 'Benzene',
    @City = 'Ny212',
    @Phone = '0310929',
    @Flag = @Flag OUTPUT;

-- Check the flag value to determine the outcome
IF @Flag = 0
    PRINT 'Customer signed up successfully.';
ELSE IF @Flag = 1
    PRINT 'CustomerNo already exists.';
ELSE IF @Flag = 2
    PRINT 'City cannot be null.';
ELSE IF @Flag = 3
    PRINT 'Phone number must be exactly 6 digits.';





	--QUESTION 3




	CREATE PROCEDURE CancelOrder
    @CustomerNo VARCHAR(10),
    @OrderNo INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @CustomerName VARCHAR(30);

    -- Check if the order belongs to the specified customer
    SELECT @CustomerName = c.Name
    FROM Customers c
    JOIN [Order] o ON c.CustomerNo = o.CustomerNo
    WHERE o.OrderNo = @OrderNo
      AND o.CustomerNo = @CustomerNo;

    -- If @CustomerName is NULL, the order does not belong to the specified customer
    IF @CustomerName IS NULL
    BEGIN
        DECLARE @ErrorMessage VARCHAR(100);
        SET @ErrorMessage = 'Order no ' + CAST(@OrderNo AS VARCHAR(10)) + ' is not of ' + @CustomerNo + '.';

        PRINT @ErrorMessage;
    END
    ELSE
    BEGIN
        -- Order belongs to the specified customer, proceed with deletion
        BEGIN TRANSACTION;

        -- Delete order details
        DELETE FROM OrderDetails
        WHERE OrderNo = @OrderNo;

        -- Delete order
        DELETE FROM [Order]
        WHERE OrderNo = @OrderNo
          AND CustomerNo = @CustomerNo;

        COMMIT TRANSACTION;

        PRINT 'Order canceled successfully.';
    END
END;


EXEC CancelOrder @CustomerNo = 'C1', @OrderNo = 1;






--QUESTION 4


CREATE PROCEDURE CalculateCustomerPoints
    @CustomerName VARCHAR(30),
    @TotalPoints INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    -- Initialize @TotalPoints variable
    SET @TotalPoints = 0;

    -- Calculate total amount spent by the customer
    DECLARE @TotalAmountSpent INT;

    SELECT @TotalAmountSpent = SUM(od.Quantity * i.Price)
    FROM Customers c
    JOIN [Order] o ON c.CustomerNo = o.CustomerNo
    JOIN OrderDetails od ON o.OrderNo = od.OrderNo
    JOIN Items i ON od.ItemNo = i.ItemNo
    WHERE c.Name = @CustomerName;

    -- Calculate total points based on amount spent
    IF @TotalAmountSpent IS NOT NULL
    BEGIN
        SET @TotalPoints = @TotalAmountSpent / 100;
    END

    -- Return total points
    SELECT @TotalPoints AS TotalPoints;
END;


DECLARE @CustomerName VARCHAR(30) = 'Benzene';
DECLARE @TotalPoints INT;

EXEC CalculateCustomerPoints
    @CustomerName = @CustomerName,
    @TotalPoints = @TotalPoints OUTPUT;

-- Display the total points for the customer
SELECT 'Total points for ' + @CustomerName + ': ' + CAST(@TotalPoints AS VARCHAR(10)) AS Result;


