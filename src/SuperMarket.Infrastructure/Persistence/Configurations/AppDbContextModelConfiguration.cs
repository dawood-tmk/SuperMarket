using Microsoft.EntityFrameworkCore;
using SuperMarket.Domain.Entities;

namespace SuperMarket.Infrastructure.Persistence.Configurations;

internal static class AppDbContextModelConfiguration
{
    public static void Configure(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<User>(entity =>
        {
            entity.Property(x => x.FullName).HasMaxLength(150).IsRequired();
            entity.Property(x => x.Mobile).HasMaxLength(25);
            entity.Property(x => x.Email).HasMaxLength(254);
            entity.Property(x => x.PasswordHash).HasMaxLength(500).IsRequired();
            entity.HasIndex(x => x.Mobile).IsUnique().HasFilter("[Mobile] IS NOT NULL");
            entity.HasIndex(x => x.Email).IsUnique().HasFilter("[Email] IS NOT NULL");
        });

        modelBuilder.Entity<Role>(entity =>
        {
            entity.Property(x => x.RoleName).HasMaxLength(50).IsRequired();
            entity.HasIndex(x => x.RoleName).IsUnique();
        });

        modelBuilder.Entity<UserRole>(entity =>
        {
            entity.HasKey(x => new { x.UserId, x.RoleId });
            entity.HasOne(x => x.User).WithMany(x => x.UserRoles).HasForeignKey(x => x.UserId).OnDelete(DeleteBehavior.Restrict);
            entity.HasOne(x => x.Role).WithMany(x => x.UserRoles).HasForeignKey(x => x.RoleId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<Customer>(entity =>
        {
            entity.Property(x => x.CustomerCode).HasMaxLength(30).IsRequired();
            entity.HasIndex(x => x.CustomerCode).IsUnique();
            entity.HasIndex(x => x.UserId).IsUnique();
            entity.HasOne(x => x.User).WithOne(x => x.Customer).HasForeignKey<Customer>(x => x.UserId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<CustomerAddress>(entity =>
        {
            entity.HasKey(x => x.AddressId);
            entity.Property(x => x.AddressType).HasMaxLength(30).IsRequired();
            entity.Property(x => x.AddressLine1).HasMaxLength(200).IsRequired();
            entity.Property(x => x.AddressLine2).HasMaxLength(200);
            entity.Property(x => x.City).HasMaxLength(100).IsRequired();
            entity.Property(x => x.Pincode).HasMaxLength(20).IsRequired();
            entity.HasIndex(x => new { x.CustomerId, x.IsDefault });
            entity.HasOne(x => x.Customer).WithMany(x => x.Addresses).HasForeignKey(x => x.CustomerId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<Store>(entity =>
        {
            entity.Property(x => x.StoreName).HasMaxLength(150).IsRequired();
            entity.Property(x => x.Address).HasMaxLength(500).IsRequired();
            entity.Property(x => x.ContactNumber).HasMaxLength(25);
            entity.HasIndex(x => x.StoreName);
        });

        modelBuilder.Entity<Category>(entity =>
        {
            entity.Property(x => x.CategoryName).HasMaxLength(120).IsRequired();
            entity.HasIndex(x => new { x.ParentCategoryId, x.CategoryName }).IsUnique();
            entity.HasOne(x => x.ParentCategory).WithMany(x => x.Subcategories).HasForeignKey(x => x.ParentCategoryId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<Brand>(entity =>
        {
            entity.Property(x => x.BrandName).HasMaxLength(120).IsRequired();
            entity.HasIndex(x => x.BrandName).IsUnique();
        });

        modelBuilder.Entity<Unit>(entity =>
        {
            entity.Property(x => x.UnitName).HasMaxLength(50).IsRequired();
            entity.Property(x => x.UnitSymbol).HasMaxLength(20).IsRequired();
            entity.HasIndex(x => x.UnitName).IsUnique();
            entity.HasIndex(x => x.UnitSymbol).IsUnique();
        });

        modelBuilder.Entity<Product>(entity =>
        {
            entity.Property(x => x.ProductCode).HasMaxLength(50).IsRequired();
            entity.Property(x => x.ProductName).HasMaxLength(200).IsRequired();
            entity.Property(x => x.Description).HasMaxLength(2000);
            entity.HasIndex(x => x.ProductCode).IsUnique();
            entity.HasIndex(x => x.ProductName);
            entity.HasOne(x => x.Category).WithMany(x => x.Products).HasForeignKey(x => x.CategoryId).OnDelete(DeleteBehavior.Restrict);
            entity.HasOne(x => x.Brand).WithMany(x => x.Products).HasForeignKey(x => x.BrandId).OnDelete(DeleteBehavior.Restrict);
            entity.HasOne(x => x.Unit).WithMany(x => x.Products).HasForeignKey(x => x.UnitId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<ProductImage>(entity =>
        {
            entity.HasKey(x => x.ImageId);
            entity.Property(x => x.ImageUrl).HasMaxLength(2048).IsRequired();
            entity.HasIndex(x => x.ProductId);
            entity.HasIndex(x => x.ProductId).IsUnique().HasFilter("[IsPrimary] = 1").HasDatabaseName("UX_ProductImages_OnePrimaryPerProduct");
            entity.HasOne(x => x.Product).WithMany(x => x.Images).HasForeignKey(x => x.ProductId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<ProductPrice>(entity =>
        {
            entity.HasKey(x => x.PriceId);
            entity.Property(x => x.MRP).HasPrecision(18, 2);
            entity.Property(x => x.SellingPrice).HasPrecision(18, 2);
            entity.HasIndex(x => new { x.ProductId, x.EffectiveFrom });
            entity.ToTable(table => table.HasCheckConstraint("CK_ProductPrices_Prices", "[MRP] >= 0 AND [SellingPrice] >= 0 AND [SellingPrice] <= [MRP]"));
            entity.ToTable(table => table.HasCheckConstraint("CK_ProductPrices_EffectiveDates", "[EffectiveTo] IS NULL OR [EffectiveTo] > [EffectiveFrom]"));
            entity.HasOne(x => x.Product).WithMany(x => x.Prices).HasForeignKey(x => x.ProductId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<TaxMaster>(entity =>
        {
            entity.HasKey(x => x.TaxId);
            entity.Property(x => x.TaxName).HasMaxLength(100).IsRequired();
            entity.Property(x => x.TaxPercentage).HasPrecision(5, 2);
            entity.HasIndex(x => x.TaxName).IsUnique();
            entity.ToTable(table => table.HasCheckConstraint("CK_TaxMaster_TaxPercentage", "[TaxPercentage] >= 0 AND [TaxPercentage] <= 100"));
        });

        modelBuilder.Entity<Supplier>(entity =>
        {
            entity.Property(x => x.SupplierName).HasMaxLength(150).IsRequired();
            entity.Property(x => x.Mobile).HasMaxLength(25);
            entity.Property(x => x.Email).HasMaxLength(254);
            entity.Property(x => x.GSTIN).HasMaxLength(20);
            entity.HasIndex(x => x.GSTIN).IsUnique().HasFilter("[GSTIN] IS NOT NULL");
            entity.HasIndex(x => x.SupplierName);
        });

        modelBuilder.Entity<Cart>(entity =>
        {
            entity.Property(x => x.CreatedDate).HasDefaultValueSql("SYSUTCDATETIME()");
            entity.HasIndex(x => new { x.CustomerId, x.CreatedDate });
            entity.HasOne(x => x.Customer).WithMany(x => x.Carts).HasForeignKey(x => x.CustomerId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<CartItem>(entity =>
        {
            entity.Property(x => x.Quantity).HasPrecision(18, 3);
            entity.HasIndex(x => new { x.CartId, x.ProductId }).IsUnique();
            entity.ToTable(table => table.HasCheckConstraint("CK_CartItems_Quantity", "[Quantity] > 0"));
            entity.HasOne(x => x.Cart).WithMany(x => x.Items).HasForeignKey(x => x.CartId).OnDelete(DeleteBehavior.Restrict);
            entity.HasOne(x => x.Product).WithMany(x => x.CartItems).HasForeignKey(x => x.ProductId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<Wishlist>(entity =>
        {
            entity.HasIndex(x => x.CustomerId).IsUnique();
            entity.HasOne(x => x.Customer).WithMany(x => x.Wishlists).HasForeignKey(x => x.CustomerId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<WishlistItem>(entity =>
        {
            entity.HasIndex(x => new { x.WishlistId, x.ProductId }).IsUnique();
            entity.HasOne(x => x.Wishlist).WithMany(x => x.Items).HasForeignKey(x => x.WishlistId).OnDelete(DeleteBehavior.Restrict);
            entity.HasOne(x => x.Product).WithMany(x => x.WishlistItems).HasForeignKey(x => x.ProductId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<Order>(entity =>
        {
            entity.Property(x => x.OrderNumber).HasMaxLength(40).IsRequired();
            entity.Property(x => x.OrderStatus).HasMaxLength(30).IsRequired();
            entity.Property(x => x.TotalAmount).HasPrecision(18, 2);
            entity.Property(x => x.OrderDate).HasDefaultValueSql("SYSUTCDATETIME()");
            entity.HasIndex(x => x.OrderNumber).IsUnique();
            entity.HasIndex(x => new { x.CustomerId, x.OrderDate });
            entity.HasIndex(x => new { x.StoreId, x.OrderDate });
            entity.ToTable(table => table.HasCheckConstraint("CK_Orders_TotalAmount", "[TotalAmount] >= 0"));
            entity.HasOne(x => x.Customer).WithMany(x => x.Orders).HasForeignKey(x => x.CustomerId).OnDelete(DeleteBehavior.Restrict);
            entity.HasOne(x => x.Store).WithMany(x => x.Orders).HasForeignKey(x => x.StoreId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<OrderItem>(entity =>
        {
            entity.Property(x => x.Quantity).HasPrecision(18, 3);
            entity.Property(x => x.UnitPrice).HasPrecision(18, 2);
            entity.Property(x => x.Discount).HasPrecision(18, 2);
            entity.Property(x => x.TaxAmount).HasPrecision(18, 2);
            entity.Property(x => x.LineTotal).HasPrecision(18, 2);
            entity.HasIndex(x => x.OrderId);
            entity.ToTable(table => table.HasCheckConstraint("CK_OrderItems_Values", "[Quantity] > 0 AND [UnitPrice] >= 0 AND [Discount] >= 0 AND [TaxAmount] >= 0 AND [LineTotal] >= 0"));
            entity.HasOne(x => x.Order).WithMany(x => x.Items).HasForeignKey(x => x.OrderId).OnDelete(DeleteBehavior.Restrict);
            entity.HasOne(x => x.Product).WithMany(x => x.OrderItems).HasForeignKey(x => x.ProductId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<Payment>(entity =>
        {
            entity.Property(x => x.PaymentMethod).HasMaxLength(40).IsRequired();
            entity.Property(x => x.TransactionReference).HasMaxLength(150);
            entity.Property(x => x.PaymentStatus).HasMaxLength(30).IsRequired();
            entity.Property(x => x.Amount).HasPrecision(18, 2);
            entity.HasIndex(x => x.OrderId);
            entity.HasIndex(x => x.TransactionReference).IsUnique().HasFilter("[TransactionReference] IS NOT NULL");
            entity.ToTable(table => table.HasCheckConstraint("CK_Payments_Amount", "[Amount] >= 0"));
            entity.HasOne(x => x.Order).WithMany(x => x.Payments).HasForeignKey(x => x.OrderId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<PaymentTransaction>(entity =>
        {
            entity.HasKey(x => x.TransactionId);
            entity.Property(x => x.GatewayReference).HasMaxLength(150);
            entity.Property(x => x.TransactionStatus).HasMaxLength(30).IsRequired();
            entity.HasIndex(x => x.PaymentId);
            entity.HasIndex(x => x.GatewayReference).IsUnique().HasFilter("[GatewayReference] IS NOT NULL");
            entity.HasOne(x => x.Payment).WithMany(x => x.Transactions).HasForeignKey(x => x.PaymentId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<Inventory>(entity =>
        {
            entity.Property(x => x.AvailableQty).HasPrecision(18, 3);
            entity.Property(x => x.ReservedQty).HasPrecision(18, 3);
            entity.Property(x => x.ReorderLevel).HasPrecision(18, 3);
            entity.HasIndex(x => new { x.StoreId, x.ProductId }).IsUnique();
            entity.ToTable(table => table.HasCheckConstraint("CK_Inventory_Quantities", "[AvailableQty] >= 0 AND [ReservedQty] >= 0 AND [ReorderLevel] >= 0"));
            entity.HasOne(x => x.Store).WithMany(x => x.Inventory).HasForeignKey(x => x.StoreId).OnDelete(DeleteBehavior.Restrict);
            entity.HasOne(x => x.Product).WithMany(x => x.Inventory).HasForeignKey(x => x.ProductId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<StockTransaction>(entity =>
        {
            entity.Property(x => x.TransactionType).HasMaxLength(30).IsRequired();
            entity.Property(x => x.Quantity).HasPrecision(18, 3);
            entity.Property(x => x.TransactionDate).HasDefaultValueSql("SYSUTCDATETIME()");
            entity.HasIndex(x => new { x.StoreId, x.ProductId, x.TransactionDate });
            entity.ToTable(table => table.HasCheckConstraint("CK_StockTransactions_Quantity", "[Quantity] > 0"));
            entity.HasOne(x => x.Product).WithMany(x => x.StockTransactions).HasForeignKey(x => x.ProductId).OnDelete(DeleteBehavior.Restrict);
            entity.HasOne(x => x.Store).WithMany(x => x.StockTransactions).HasForeignKey(x => x.StoreId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<PurchaseOrder>(entity =>
        {
            entity.Property(x => x.Status).HasMaxLength(30).IsRequired();
            entity.Property(x => x.OrderDate).HasDefaultValueSql("SYSUTCDATETIME()");
            entity.HasIndex(x => new { x.SupplierId, x.OrderDate });
            entity.HasOne(x => x.Supplier).WithMany(x => x.PurchaseOrders).HasForeignKey(x => x.SupplierId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<PurchaseOrderItem>(entity =>
        {
            entity.Property(x => x.Quantity).HasPrecision(18, 3);
            entity.Property(x => x.UnitCost).HasPrecision(18, 2);
            entity.HasIndex(x => new { x.PurchaseOrderId, x.ProductId }).IsUnique();
            entity.ToTable(table => table.HasCheckConstraint("CK_PurchaseOrderItems_Values", "[Quantity] > 0 AND [UnitCost] >= 0"));
            entity.HasOne(x => x.PurchaseOrder).WithMany(x => x.Items).HasForeignKey(x => x.PurchaseOrderId).OnDelete(DeleteBehavior.Restrict);
            entity.HasOne(x => x.Product).WithMany(x => x.PurchaseOrderItems).HasForeignKey(x => x.ProductId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<GoodsReceipt>(entity =>
        {
            entity.Property(x => x.ReceivedDate).HasDefaultValueSql("SYSUTCDATETIME()");
            entity.HasIndex(x => new { x.PurchaseOrderId, x.ReceivedDate });
            entity.HasOne(x => x.PurchaseOrder).WithMany(x => x.GoodsReceipts).HasForeignKey(x => x.PurchaseOrderId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<ProductBatch>(entity =>
        {
            entity.HasKey(x => x.BatchId);
            entity.Property(x => x.BatchNumber).HasMaxLength(80).IsRequired();
            entity.Property(x => x.Quantity).HasPrecision(18, 3);
            entity.HasIndex(x => new { x.ProductId, x.BatchNumber }).IsUnique();
            entity.ToTable(table => table.HasCheckConstraint("CK_ProductBatches_Quantity", "[Quantity] >= 0"));
            entity.HasOne(x => x.Product).WithMany(x => x.Batches).HasForeignKey(x => x.ProductId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<Coupon>(entity =>
        {
            entity.Property(x => x.CouponCode).HasMaxLength(50).IsRequired();
            entity.Property(x => x.DiscountType).HasMaxLength(20).IsRequired();
            entity.Property(x => x.DiscountValue).HasPrecision(18, 2);
            entity.HasIndex(x => x.CouponCode).IsUnique();
            entity.HasIndex(x => x.ExpiryDate);
            entity.ToTable(table => table.HasCheckConstraint("CK_Coupons_DiscountValue", "[DiscountValue] > 0"));
        });

        modelBuilder.Entity<OrderCoupon>(entity =>
        {
            entity.Property(x => x.DiscountAmount).HasPrecision(18, 2);
            entity.HasIndex(x => new { x.OrderId, x.CouponId }).IsUnique();
            entity.ToTable(table => table.HasCheckConstraint("CK_OrderCoupons_DiscountAmount", "[DiscountAmount] >= 0"));
            entity.HasOne(x => x.Order).WithMany(x => x.Coupons).HasForeignKey(x => x.OrderId).OnDelete(DeleteBehavior.Restrict);
            entity.HasOne(x => x.Coupon).WithMany(x => x.Orders).HasForeignKey(x => x.CouponId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<Delivery>(entity =>
        {
            entity.Property(x => x.DeliveryStatus).HasMaxLength(30).IsRequired();
            entity.HasIndex(x => x.OrderId).IsUnique();
            entity.HasIndex(x => x.DeliveryPersonId);
            entity.HasOne(x => x.Order).WithOne(x => x.Delivery).HasForeignKey<Delivery>(x => x.OrderId).OnDelete(DeleteBehavior.Restrict);
            entity.HasOne(x => x.DeliveryPerson).WithMany(x => x.Deliveries).HasForeignKey(x => x.DeliveryPersonId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<DeliverySlot>(entity =>
        {
            entity.HasKey(x => x.SlotId);
            entity.HasIndex(x => new { x.StoreId, x.StartTime, x.EndTime }).IsUnique();
            entity.ToTable(table => table.HasCheckConstraint("CK_DeliverySlots_Values", "[StartTime] < [EndTime] AND [Capacity] > 0"));
            entity.HasOne(x => x.Store).WithMany(x => x.DeliverySlots).HasForeignKey(x => x.StoreId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<Review>(entity =>
        {
            entity.Property(x => x.Comments).HasMaxLength(2000);
            entity.HasIndex(x => new { x.CustomerId, x.ProductId }).IsUnique();
            entity.HasIndex(x => x.ProductId);
            entity.ToTable(table => table.HasCheckConstraint("CK_Reviews_Rating", "[Rating] >= 1 AND [Rating] <= 5"));
            entity.HasOne(x => x.Customer).WithMany(x => x.Reviews).HasForeignKey(x => x.CustomerId).OnDelete(DeleteBehavior.Restrict);
            entity.HasOne(x => x.Product).WithMany(x => x.Reviews).HasForeignKey(x => x.ProductId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<Notification>(entity =>
        {
            entity.Property(x => x.Title).HasMaxLength(200).IsRequired();
            entity.Property(x => x.Message).HasMaxLength(4000).IsRequired();
            entity.HasIndex(x => new { x.UserId, x.IsRead });
            entity.HasOne(x => x.User).WithMany(x => x.Notifications).HasForeignKey(x => x.UserId).OnDelete(DeleteBehavior.Restrict);
        });

        modelBuilder.Entity<Refund>(entity =>
        {
            entity.Property(x => x.RefundAmount).HasPrecision(18, 2);
            entity.Property(x => x.RefundStatus).HasMaxLength(30).IsRequired();
            entity.HasIndex(x => x.PaymentId);
            entity.HasIndex(x => x.OrderId);
            entity.ToTable(table => table.HasCheckConstraint("CK_Refunds_RefundAmount", "[RefundAmount] > 0"));
            entity.HasOne(x => x.Payment).WithMany(x => x.Refunds).HasForeignKey(x => x.PaymentId).OnDelete(DeleteBehavior.Restrict);
            entity.HasOne(x => x.Order).WithMany(x => x.Refunds).HasForeignKey(x => x.OrderId).OnDelete(DeleteBehavior.Restrict);
        });
    }
}
