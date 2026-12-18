IF OBJECT_ID(N'[__EFMigrationsHistory]') IS NULL
BEGIN
    CREATE TABLE [__EFMigrationsHistory] (
        [MigrationId] nvarchar(150) NOT NULL,
        [ProductVersion] nvarchar(32) NOT NULL,
        CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
    );
END;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [Brands] (
        [BrandId] int NOT NULL IDENTITY,
        [BrandName] nvarchar(120) NOT NULL,
        CONSTRAINT [PK_Brands] PRIMARY KEY ([BrandId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [Categories] (
        [CategoryId] int NOT NULL IDENTITY,
        [CategoryName] nvarchar(120) NOT NULL,
        [ParentCategoryId] int NULL,
        CONSTRAINT [PK_Categories] PRIMARY KEY ([CategoryId]),
        CONSTRAINT [FK_Categories_Categories_ParentCategoryId] FOREIGN KEY ([ParentCategoryId]) REFERENCES [Categories] ([CategoryId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [Coupons] (
        [CouponId] int NOT NULL IDENTITY,
        [CouponCode] nvarchar(50) NOT NULL,
        [DiscountType] nvarchar(20) NOT NULL,
        [DiscountValue] decimal(18,2) NOT NULL,
        [ExpiryDate] datetime2 NOT NULL,
        CONSTRAINT [PK_Coupons] PRIMARY KEY ([CouponId]),
        CONSTRAINT [CK_Coupons_DiscountValue] CHECK ([DiscountValue] > 0)
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [Roles] (
        [RoleId] int NOT NULL IDENTITY,
        [RoleName] nvarchar(50) NOT NULL,
        CONSTRAINT [PK_Roles] PRIMARY KEY ([RoleId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [Stores] (
        [StoreId] int NOT NULL IDENTITY,
        [StoreName] nvarchar(150) NOT NULL,
        [Address] nvarchar(500) NOT NULL,
        [ContactNumber] nvarchar(25) NULL,
        CONSTRAINT [PK_Stores] PRIMARY KEY ([StoreId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [Suppliers] (
        [SupplierId] int NOT NULL IDENTITY,
        [SupplierName] nvarchar(150) NOT NULL,
        [Mobile] nvarchar(25) NULL,
        [Email] nvarchar(254) NULL,
        [GSTIN] nvarchar(20) NULL,
        CONSTRAINT [PK_Suppliers] PRIMARY KEY ([SupplierId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [TaxMaster] (
        [TaxId] int NOT NULL IDENTITY,
        [TaxName] nvarchar(100) NOT NULL,
        [TaxPercentage] decimal(5,2) NOT NULL,
        CONSTRAINT [PK_TaxMaster] PRIMARY KEY ([TaxId]),
        CONSTRAINT [CK_TaxMaster_TaxPercentage] CHECK ([TaxPercentage] >= 0 AND [TaxPercentage] <= 100)
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [Units] (
        [UnitId] int NOT NULL IDENTITY,
        [UnitName] nvarchar(50) NOT NULL,
        [UnitSymbol] nvarchar(20) NOT NULL,
        CONSTRAINT [PK_Units] PRIMARY KEY ([UnitId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [Users] (
        [UserId] int NOT NULL IDENTITY,
        [FullName] nvarchar(150) NOT NULL,
        [Mobile] nvarchar(25) NULL,
        [Email] nvarchar(254) NULL,
        [PasswordHash] nvarchar(500) NOT NULL,
        [IsActive] bit NOT NULL,
        CONSTRAINT [PK_Users] PRIMARY KEY ([UserId])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [DeliverySlots] (
        [SlotId] int NOT NULL IDENTITY,
        [StoreId] int NOT NULL,
        [StartTime] time NOT NULL,
        [EndTime] time NOT NULL,
        [Capacity] int NOT NULL,
        CONSTRAINT [PK_DeliverySlots] PRIMARY KEY ([SlotId]),
        CONSTRAINT [CK_DeliverySlots_Values] CHECK ([StartTime] < [EndTime] AND [Capacity] > 0),
        CONSTRAINT [FK_DeliverySlots_Stores_StoreId] FOREIGN KEY ([StoreId]) REFERENCES [Stores] ([StoreId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [PurchaseOrders] (
        [PurchaseOrderId] int NOT NULL IDENTITY,
        [SupplierId] int NOT NULL,
        [OrderDate] datetime2 NOT NULL DEFAULT (SYSUTCDATETIME()),
        [Status] nvarchar(30) NOT NULL,
        CONSTRAINT [PK_PurchaseOrders] PRIMARY KEY ([PurchaseOrderId]),
        CONSTRAINT [FK_PurchaseOrders_Suppliers_SupplierId] FOREIGN KEY ([SupplierId]) REFERENCES [Suppliers] ([SupplierId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [Products] (
        [ProductId] int NOT NULL IDENTITY,
        [ProductCode] nvarchar(50) NOT NULL,
        [ProductName] nvarchar(200) NOT NULL,
        [CategoryId] int NOT NULL,
        [BrandId] int NOT NULL,
        [UnitId] int NOT NULL,
        [Description] nvarchar(2000) NULL,
        CONSTRAINT [PK_Products] PRIMARY KEY ([ProductId]),
        CONSTRAINT [FK_Products_Brands_BrandId] FOREIGN KEY ([BrandId]) REFERENCES [Brands] ([BrandId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Products_Categories_CategoryId] FOREIGN KEY ([CategoryId]) REFERENCES [Categories] ([CategoryId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Products_Units_UnitId] FOREIGN KEY ([UnitId]) REFERENCES [Units] ([UnitId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [Customers] (
        [CustomerId] int NOT NULL IDENTITY,
        [UserId] int NOT NULL,
        [CustomerCode] nvarchar(30) NOT NULL,
        [DateOfBirth] date NULL,
        CONSTRAINT [PK_Customers] PRIMARY KEY ([CustomerId]),
        CONSTRAINT [FK_Customers_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([UserId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [Notifications] (
        [NotificationId] int NOT NULL IDENTITY,
        [UserId] int NOT NULL,
        [Title] nvarchar(200) NOT NULL,
        [Message] nvarchar(4000) NOT NULL,
        [IsRead] bit NOT NULL,
        CONSTRAINT [PK_Notifications] PRIMARY KEY ([NotificationId]),
        CONSTRAINT [FK_Notifications_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([UserId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [UserRoles] (
        [UserId] int NOT NULL,
        [RoleId] int NOT NULL,
        CONSTRAINT [PK_UserRoles] PRIMARY KEY ([UserId], [RoleId]),
        CONSTRAINT [FK_UserRoles_Roles_RoleId] FOREIGN KEY ([RoleId]) REFERENCES [Roles] ([RoleId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_UserRoles_Users_UserId] FOREIGN KEY ([UserId]) REFERENCES [Users] ([UserId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [GoodsReceipts] (
        [GoodsReceiptId] int NOT NULL IDENTITY,
        [PurchaseOrderId] int NOT NULL,
        [ReceivedDate] datetime2 NOT NULL DEFAULT (SYSUTCDATETIME()),
        CONSTRAINT [PK_GoodsReceipts] PRIMARY KEY ([GoodsReceiptId]),
        CONSTRAINT [FK_GoodsReceipts_PurchaseOrders_PurchaseOrderId] FOREIGN KEY ([PurchaseOrderId]) REFERENCES [PurchaseOrders] ([PurchaseOrderId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [Inventory] (
        [InventoryId] int NOT NULL IDENTITY,
        [StoreId] int NOT NULL,
        [ProductId] int NOT NULL,
        [AvailableQty] decimal(18,3) NOT NULL,
        [ReservedQty] decimal(18,3) NOT NULL,
        [ReorderLevel] decimal(18,3) NOT NULL,
        CONSTRAINT [PK_Inventory] PRIMARY KEY ([InventoryId]),
        CONSTRAINT [CK_Inventory_Quantities] CHECK ([AvailableQty] >= 0 AND [ReservedQty] >= 0 AND [ReorderLevel] >= 0),
        CONSTRAINT [FK_Inventory_Products_ProductId] FOREIGN KEY ([ProductId]) REFERENCES [Products] ([ProductId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Inventory_Stores_StoreId] FOREIGN KEY ([StoreId]) REFERENCES [Stores] ([StoreId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [ProductBatches] (
        [BatchId] int NOT NULL IDENTITY,
        [ProductId] int NOT NULL,
        [BatchNumber] nvarchar(80) NOT NULL,
        [ExpiryDate] date NULL,
        [Quantity] decimal(18,3) NOT NULL,
        CONSTRAINT [PK_ProductBatches] PRIMARY KEY ([BatchId]),
        CONSTRAINT [CK_ProductBatches_Quantity] CHECK ([Quantity] >= 0),
        CONSTRAINT [FK_ProductBatches_Products_ProductId] FOREIGN KEY ([ProductId]) REFERENCES [Products] ([ProductId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [ProductImages] (
        [ImageId] int NOT NULL IDENTITY,
        [ProductId] int NOT NULL,
        [ImageUrl] nvarchar(2048) NOT NULL,
        [IsPrimary] bit NOT NULL,
        CONSTRAINT [PK_ProductImages] PRIMARY KEY ([ImageId]),
        CONSTRAINT [FK_ProductImages_Products_ProductId] FOREIGN KEY ([ProductId]) REFERENCES [Products] ([ProductId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [ProductPrices] (
        [PriceId] int NOT NULL IDENTITY,
        [ProductId] int NOT NULL,
        [MRP] decimal(18,2) NOT NULL,
        [SellingPrice] decimal(18,2) NOT NULL,
        [EffectiveFrom] datetime2 NOT NULL,
        [EffectiveTo] datetime2 NULL,
        CONSTRAINT [PK_ProductPrices] PRIMARY KEY ([PriceId]),
        CONSTRAINT [CK_ProductPrices_EffectiveDates] CHECK ([EffectiveTo] IS NULL OR [EffectiveTo] > [EffectiveFrom]),
        CONSTRAINT [CK_ProductPrices_Prices] CHECK ([MRP] >= 0 AND [SellingPrice] >= 0 AND [SellingPrice] <= [MRP]),
        CONSTRAINT [FK_ProductPrices_Products_ProductId] FOREIGN KEY ([ProductId]) REFERENCES [Products] ([ProductId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [PurchaseOrderItems] (
        [PurchaseOrderItemId] int NOT NULL IDENTITY,
        [PurchaseOrderId] int NOT NULL,
        [ProductId] int NOT NULL,
        [Quantity] decimal(18,3) NOT NULL,
        [UnitCost] decimal(18,2) NOT NULL,
        CONSTRAINT [PK_PurchaseOrderItems] PRIMARY KEY ([PurchaseOrderItemId]),
        CONSTRAINT [CK_PurchaseOrderItems_Values] CHECK ([Quantity] > 0 AND [UnitCost] >= 0),
        CONSTRAINT [FK_PurchaseOrderItems_Products_ProductId] FOREIGN KEY ([ProductId]) REFERENCES [Products] ([ProductId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_PurchaseOrderItems_PurchaseOrders_PurchaseOrderId] FOREIGN KEY ([PurchaseOrderId]) REFERENCES [PurchaseOrders] ([PurchaseOrderId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [StockTransactions] (
        [StockTransactionId] int NOT NULL IDENTITY,
        [ProductId] int NOT NULL,
        [StoreId] int NOT NULL,
        [TransactionType] nvarchar(30) NOT NULL,
        [Quantity] decimal(18,3) NOT NULL,
        [ReferenceId] int NULL,
        [TransactionDate] datetime2 NOT NULL DEFAULT (SYSUTCDATETIME()),
        CONSTRAINT [PK_StockTransactions] PRIMARY KEY ([StockTransactionId]),
        CONSTRAINT [CK_StockTransactions_Quantity] CHECK ([Quantity] > 0),
        CONSTRAINT [FK_StockTransactions_Products_ProductId] FOREIGN KEY ([ProductId]) REFERENCES [Products] ([ProductId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_StockTransactions_Stores_StoreId] FOREIGN KEY ([StoreId]) REFERENCES [Stores] ([StoreId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [Carts] (
        [CartId] int NOT NULL IDENTITY,
        [CustomerId] int NOT NULL,
        [CreatedDate] datetime2 NOT NULL DEFAULT (SYSUTCDATETIME()),
        CONSTRAINT [PK_Carts] PRIMARY KEY ([CartId]),
        CONSTRAINT [FK_Carts_Customers_CustomerId] FOREIGN KEY ([CustomerId]) REFERENCES [Customers] ([CustomerId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [CustomerAddresses] (
        [AddressId] int NOT NULL IDENTITY,
        [CustomerId] int NOT NULL,
        [AddressType] nvarchar(30) NOT NULL,
        [AddressLine1] nvarchar(200) NOT NULL,
        [AddressLine2] nvarchar(200) NULL,
        [City] nvarchar(100) NOT NULL,
        [Pincode] nvarchar(20) NOT NULL,
        [IsDefault] bit NOT NULL,
        CONSTRAINT [PK_CustomerAddresses] PRIMARY KEY ([AddressId]),
        CONSTRAINT [FK_CustomerAddresses_Customers_CustomerId] FOREIGN KEY ([CustomerId]) REFERENCES [Customers] ([CustomerId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [Orders] (
        [OrderId] int NOT NULL IDENTITY,
        [OrderNumber] nvarchar(40) NOT NULL,
        [CustomerId] int NOT NULL,
        [StoreId] int NOT NULL,
        [OrderDate] datetime2 NOT NULL DEFAULT (SYSUTCDATETIME()),
        [OrderStatus] nvarchar(30) NOT NULL,
        [TotalAmount] decimal(18,2) NOT NULL,
        CONSTRAINT [PK_Orders] PRIMARY KEY ([OrderId]),
        CONSTRAINT [CK_Orders_TotalAmount] CHECK ([TotalAmount] >= 0),
        CONSTRAINT [FK_Orders_Customers_CustomerId] FOREIGN KEY ([CustomerId]) REFERENCES [Customers] ([CustomerId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Orders_Stores_StoreId] FOREIGN KEY ([StoreId]) REFERENCES [Stores] ([StoreId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [Reviews] (
        [ReviewId] int NOT NULL IDENTITY,
        [CustomerId] int NOT NULL,
        [ProductId] int NOT NULL,
        [Rating] int NOT NULL,
        [Comments] nvarchar(2000) NULL,
        CONSTRAINT [PK_Reviews] PRIMARY KEY ([ReviewId]),
        CONSTRAINT [CK_Reviews_Rating] CHECK ([Rating] >= 1 AND [Rating] <= 5),
        CONSTRAINT [FK_Reviews_Customers_CustomerId] FOREIGN KEY ([CustomerId]) REFERENCES [Customers] ([CustomerId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Reviews_Products_ProductId] FOREIGN KEY ([ProductId]) REFERENCES [Products] ([ProductId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [Wishlists] (
        [WishlistId] int NOT NULL IDENTITY,
        [CustomerId] int NOT NULL,
        CONSTRAINT [PK_Wishlists] PRIMARY KEY ([WishlistId]),
        CONSTRAINT [FK_Wishlists_Customers_CustomerId] FOREIGN KEY ([CustomerId]) REFERENCES [Customers] ([CustomerId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [CartItems] (
        [CartItemId] int NOT NULL IDENTITY,
        [CartId] int NOT NULL,
        [ProductId] int NOT NULL,
        [Quantity] decimal(18,3) NOT NULL,
        CONSTRAINT [PK_CartItems] PRIMARY KEY ([CartItemId]),
        CONSTRAINT [CK_CartItems_Quantity] CHECK ([Quantity] > 0),
        CONSTRAINT [FK_CartItems_Carts_CartId] FOREIGN KEY ([CartId]) REFERENCES [Carts] ([CartId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_CartItems_Products_ProductId] FOREIGN KEY ([ProductId]) REFERENCES [Products] ([ProductId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [Deliveries] (
        [DeliveryId] int NOT NULL IDENTITY,
        [OrderId] int NOT NULL,
        [DeliveryPersonId] int NOT NULL,
        [DeliveryStatus] nvarchar(30) NOT NULL,
        CONSTRAINT [PK_Deliveries] PRIMARY KEY ([DeliveryId]),
        CONSTRAINT [FK_Deliveries_Orders_OrderId] FOREIGN KEY ([OrderId]) REFERENCES [Orders] ([OrderId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Deliveries_Users_DeliveryPersonId] FOREIGN KEY ([DeliveryPersonId]) REFERENCES [Users] ([UserId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [OrderCoupons] (
        [OrderCouponId] int NOT NULL IDENTITY,
        [OrderId] int NOT NULL,
        [CouponId] int NOT NULL,
        [DiscountAmount] decimal(18,2) NOT NULL,
        CONSTRAINT [PK_OrderCoupons] PRIMARY KEY ([OrderCouponId]),
        CONSTRAINT [CK_OrderCoupons_DiscountAmount] CHECK ([DiscountAmount] >= 0),
        CONSTRAINT [FK_OrderCoupons_Coupons_CouponId] FOREIGN KEY ([CouponId]) REFERENCES [Coupons] ([CouponId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_OrderCoupons_Orders_OrderId] FOREIGN KEY ([OrderId]) REFERENCES [Orders] ([OrderId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [OrderItems] (
        [OrderItemId] int NOT NULL IDENTITY,
        [OrderId] int NOT NULL,
        [ProductId] int NOT NULL,
        [Quantity] decimal(18,3) NOT NULL,
        [UnitPrice] decimal(18,2) NOT NULL,
        [Discount] decimal(18,2) NOT NULL,
        [TaxAmount] decimal(18,2) NOT NULL,
        [LineTotal] decimal(18,2) NOT NULL,
        CONSTRAINT [PK_OrderItems] PRIMARY KEY ([OrderItemId]),
        CONSTRAINT [CK_OrderItems_Values] CHECK ([Quantity] > 0 AND [UnitPrice] >= 0 AND [Discount] >= 0 AND [TaxAmount] >= 0 AND [LineTotal] >= 0),
        CONSTRAINT [FK_OrderItems_Orders_OrderId] FOREIGN KEY ([OrderId]) REFERENCES [Orders] ([OrderId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_OrderItems_Products_ProductId] FOREIGN KEY ([ProductId]) REFERENCES [Products] ([ProductId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [Payments] (
        [PaymentId] int NOT NULL IDENTITY,
        [OrderId] int NOT NULL,
        [PaymentMethod] nvarchar(40) NOT NULL,
        [TransactionReference] nvarchar(150) NULL,
        [Amount] decimal(18,2) NOT NULL,
        [PaymentStatus] nvarchar(30) NOT NULL,
        CONSTRAINT [PK_Payments] PRIMARY KEY ([PaymentId]),
        CONSTRAINT [CK_Payments_Amount] CHECK ([Amount] >= 0),
        CONSTRAINT [FK_Payments_Orders_OrderId] FOREIGN KEY ([OrderId]) REFERENCES [Orders] ([OrderId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [WishlistItems] (
        [WishlistItemId] int NOT NULL IDENTITY,
        [WishlistId] int NOT NULL,
        [ProductId] int NOT NULL,
        CONSTRAINT [PK_WishlistItems] PRIMARY KEY ([WishlistItemId]),
        CONSTRAINT [FK_WishlistItems_Products_ProductId] FOREIGN KEY ([ProductId]) REFERENCES [Products] ([ProductId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_WishlistItems_Wishlists_WishlistId] FOREIGN KEY ([WishlistId]) REFERENCES [Wishlists] ([WishlistId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [PaymentTransactions] (
        [TransactionId] int NOT NULL IDENTITY,
        [PaymentId] int NOT NULL,
        [GatewayReference] nvarchar(150) NULL,
        [TransactionStatus] nvarchar(30) NOT NULL,
        CONSTRAINT [PK_PaymentTransactions] PRIMARY KEY ([TransactionId]),
        CONSTRAINT [FK_PaymentTransactions_Payments_PaymentId] FOREIGN KEY ([PaymentId]) REFERENCES [Payments] ([PaymentId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE TABLE [Refunds] (
        [RefundId] int NOT NULL IDENTITY,
        [PaymentId] int NOT NULL,
        [OrderId] int NOT NULL,
        [RefundAmount] decimal(18,2) NOT NULL,
        [RefundStatus] nvarchar(30) NOT NULL,
        CONSTRAINT [PK_Refunds] PRIMARY KEY ([RefundId]),
        CONSTRAINT [CK_Refunds_RefundAmount] CHECK ([RefundAmount] > 0),
        CONSTRAINT [FK_Refunds_Orders_OrderId] FOREIGN KEY ([OrderId]) REFERENCES [Orders] ([OrderId]) ON DELETE NO ACTION,
        CONSTRAINT [FK_Refunds_Payments_PaymentId] FOREIGN KEY ([PaymentId]) REFERENCES [Payments] ([PaymentId]) ON DELETE NO ACTION
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Brands_BrandName] ON [Brands] ([BrandName]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_CartItems_CartId_ProductId] ON [CartItems] ([CartId], [ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_CartItems_ProductId] ON [CartItems] ([ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Carts_CustomerId_CreatedDate] ON [Carts] ([CustomerId], [CreatedDate]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_Categories_ParentCategoryId_CategoryName] ON [Categories] ([ParentCategoryId], [CategoryName]) WHERE [ParentCategoryId] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Coupons_CouponCode] ON [Coupons] ([CouponCode]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Coupons_ExpiryDate] ON [Coupons] ([ExpiryDate]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_CustomerAddresses_CustomerId_IsDefault] ON [CustomerAddresses] ([CustomerId], [IsDefault]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Customers_CustomerCode] ON [Customers] ([CustomerCode]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Customers_UserId] ON [Customers] ([UserId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Deliveries_DeliveryPersonId] ON [Deliveries] ([DeliveryPersonId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Deliveries_OrderId] ON [Deliveries] ([OrderId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_DeliverySlots_StoreId_StartTime_EndTime] ON [DeliverySlots] ([StoreId], [StartTime], [EndTime]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_GoodsReceipts_PurchaseOrderId_ReceivedDate] ON [GoodsReceipts] ([PurchaseOrderId], [ReceivedDate]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Inventory_ProductId] ON [Inventory] ([ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Inventory_StoreId_ProductId] ON [Inventory] ([StoreId], [ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Notifications_UserId_IsRead] ON [Notifications] ([UserId], [IsRead]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_OrderCoupons_CouponId] ON [OrderCoupons] ([CouponId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_OrderCoupons_OrderId_CouponId] ON [OrderCoupons] ([OrderId], [CouponId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_OrderItems_OrderId] ON [OrderItems] ([OrderId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_OrderItems_ProductId] ON [OrderItems] ([ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Orders_CustomerId_OrderDate] ON [Orders] ([CustomerId], [OrderDate]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Orders_OrderNumber] ON [Orders] ([OrderNumber]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Orders_StoreId_OrderDate] ON [Orders] ([StoreId], [OrderDate]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Payments_OrderId] ON [Payments] ([OrderId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_Payments_TransactionReference] ON [Payments] ([TransactionReference]) WHERE [TransactionReference] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_PaymentTransactions_GatewayReference] ON [PaymentTransactions] ([GatewayReference]) WHERE [GatewayReference] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_PaymentTransactions_PaymentId] ON [PaymentTransactions] ([PaymentId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_ProductBatches_ProductId_BatchNumber] ON [ProductBatches] ([ProductId], [BatchNumber]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [UX_ProductImages_OnePrimaryPerProduct] ON [ProductImages] ([ProductId]) WHERE [IsPrimary] = 1');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_ProductPrices_ProductId_EffectiveFrom] ON [ProductPrices] ([ProductId], [EffectiveFrom]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Products_BrandId] ON [Products] ([BrandId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Products_CategoryId] ON [Products] ([CategoryId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Products_ProductCode] ON [Products] ([ProductCode]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Products_ProductName] ON [Products] ([ProductName]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Products_UnitId] ON [Products] ([UnitId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_PurchaseOrderItems_ProductId] ON [PurchaseOrderItems] ([ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_PurchaseOrderItems_PurchaseOrderId_ProductId] ON [PurchaseOrderItems] ([PurchaseOrderId], [ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_PurchaseOrders_SupplierId_OrderDate] ON [PurchaseOrders] ([SupplierId], [OrderDate]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Refunds_OrderId] ON [Refunds] ([OrderId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Refunds_PaymentId] ON [Refunds] ([PaymentId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Reviews_CustomerId_ProductId] ON [Reviews] ([CustomerId], [ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Reviews_ProductId] ON [Reviews] ([ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Roles_RoleName] ON [Roles] ([RoleName]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_StockTransactions_ProductId] ON [StockTransactions] ([ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_StockTransactions_StoreId_ProductId_TransactionDate] ON [StockTransactions] ([StoreId], [ProductId], [TransactionDate]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Stores_StoreName] ON [Stores] ([StoreName]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_Suppliers_GSTIN] ON [Suppliers] ([GSTIN]) WHERE [GSTIN] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_Suppliers_SupplierName] ON [Suppliers] ([SupplierName]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_TaxMaster_TaxName] ON [TaxMaster] ([TaxName]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Units_UnitName] ON [Units] ([UnitName]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Units_UnitSymbol] ON [Units] ([UnitSymbol]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_UserRoles_RoleId] ON [UserRoles] ([RoleId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_Users_Email] ON [Users] ([Email]) WHERE [Email] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    EXEC(N'CREATE UNIQUE INDEX [IX_Users_Mobile] ON [Users] ([Mobile]) WHERE [Mobile] IS NOT NULL');
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE INDEX [IX_WishlistItems_ProductId] ON [WishlistItems] ([ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_WishlistItems_WishlistId_ProductId] ON [WishlistItems] ([WishlistId], [ProductId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    CREATE UNIQUE INDEX [IX_Wishlists_CustomerId] ON [Wishlists] ([CustomerId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261218125417_InitialCreate'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261218125417_InitialCreate', N'10.0.16');
END;

COMMIT;
GO

