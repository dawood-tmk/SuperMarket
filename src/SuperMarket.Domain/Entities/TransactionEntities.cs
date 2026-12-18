namespace SuperMarket.Domain.Entities;

public sealed class Cart
{
    public int CartId { get; set; }
    public int CustomerId { get; set; }
    public DateTime CreatedDate { get; set; }
    public Customer Customer { get; set; } = null!;
    public ICollection<CartItem> Items { get; set; } = new List<CartItem>();
}

public sealed class CartItem
{
    public int CartItemId { get; set; }
    public int CartId { get; set; }
    public int ProductId { get; set; }
    public decimal Quantity { get; set; }
    public Cart Cart { get; set; } = null!;
    public Product Product { get; set; } = null!;
}

public sealed class Wishlist
{
    public int WishlistId { get; set; }
    public int CustomerId { get; set; }
    public Customer Customer { get; set; } = null!;
    public ICollection<WishlistItem> Items { get; set; } = new List<WishlistItem>();
}

public sealed class WishlistItem
{
    public int WishlistItemId { get; set; }
    public int WishlistId { get; set; }
    public int ProductId { get; set; }
    public Wishlist Wishlist { get; set; } = null!;
    public Product Product { get; set; } = null!;
}

public sealed class Order
{
    public int OrderId { get; set; }
    public string OrderNumber { get; set; } = string.Empty;
    public int CustomerId { get; set; }
    public int StoreId { get; set; }
    public DateTime OrderDate { get; set; }
    public string OrderStatus { get; set; } = string.Empty;
    public decimal TotalAmount { get; set; }
    public Customer Customer { get; set; } = null!;
    public Store Store { get; set; } = null!;
    public ICollection<OrderItem> Items { get; set; } = new List<OrderItem>();
    public ICollection<Payment> Payments { get; set; } = new List<Payment>();
    public ICollection<OrderCoupon> Coupons { get; set; } = new List<OrderCoupon>();
    public Delivery? Delivery { get; set; }
    public ICollection<Refund> Refunds { get; set; } = new List<Refund>();
}

public sealed class OrderItem
{
    public int OrderItemId { get; set; }
    public int OrderId { get; set; }
    public int ProductId { get; set; }
    public decimal Quantity { get; set; }
    public decimal UnitPrice { get; set;}
    public decimal Discount { get; set; }
    public decimal TaxAmount { get; set; }
    public decimal LineTotal { get; set; }
    public Order Order { get; set; } = null!;
    public Product Product { get; set; } = null!;
}

public sealed class Payment
{
    public int PaymentId { get; set; }
    public int OrderId { get; set; }
    public string PaymentMethod { get; set; } = string.Empty;
    public string? TransactionReference { get; set; }
    public decimal Amount { get; set; }
    public string PaymentStatus { get; set; } = string.Empty;
    public Order Order { get; set; } = null!;
    public ICollection<PaymentTransaction> Transactions { get; set; } = new List<PaymentTransaction>();
    public ICollection<Refund> Refunds { get; set; } = new List<Refund>();
}

public sealed class PaymentTransaction
{
    public int TransactionId { get; set; }
    public int PaymentId { get; set; }
    public string? GatewayReference { get; set; }
    public string TransactionStatus { get; set; } = string.Empty;
    public Payment Payment { get; set; } = null!;
}

public sealed class Inventory
{
    public int InventoryId { get; set; }
    public int StoreId { get; set; }
    public int ProductId { get; set; }
    public decimal AvailableQty { get; set; }
    public decimal ReservedQty { get; set; }
    public decimal ReorderLevel { get; set; }
    public Store Store { get; set; } = null!;
    public Product Product { get; set; } = null!;
}

public sealed class StockTransaction
{
    public int StockTransactionId { get; set; }
    public int ProductId { get; set; }
    public int StoreId { get; set; }
    public string TransactionType { get; set; } = string.Empty;
    public decimal Quantity { get; set; }
    public int? ReferenceId { get; set; }
    public DateTime TransactionDate { get; set; }
    public Product Product { get; set; } = null!;
    public Store Store { get; set; } = null!;
}

public sealed class PurchaseOrder
{
    public int PurchaseOrderId { get; set; }
    public int SupplierId { get; set; }
    public DateTime OrderDate { get; set; }
    public string Status { get; set; } = string.Empty;
    public Supplier Supplier { get; set; } = null!;
    public ICollection<PurchaseOrderItem> Items { get; set; } = new List<PurchaseOrderItem>();
    public ICollection<GoodsReceipt> GoodsReceipts { get; set; } = new List<GoodsReceipt>();
}

public sealed class PurchaseOrderItem
{
    public int PurchaseOrderItemId { get; set; }
    public int PurchaseOrderId { get; set; }
    public int ProductId { get; set; }
    public decimal Quantity { get; set; }
    public decimal UnitCost { get; set; }
    public PurchaseOrder PurchaseOrder { get; set; } = null!;
    public Product Product { get; set; } = null!;
}

public sealed class GoodsReceipt
{
    public int GoodsReceiptId { get; set; }
    public int PurchaseOrderId { get; set; }
    public DateTime ReceivedDate { get; set; }
    public PurchaseOrder PurchaseOrder { get; set; } = null!;
}

public sealed class ProductBatch
{
    public int BatchId { get; set; }
    public int ProductId { get; set; }
    public string BatchNumber { get; set; } = string.Empty;
    public DateOnly? ExpiryDate { get; set; }
    public decimal Quantity { get; set; }
    public Product Product { get; set; } = null!;
}

public sealed class Coupon
{
    public int CouponId { get; set; }
    public string CouponCode { get; set; } = string.Empty;
    public string DiscountType { get; set; } = string.Empty;
    public decimal DiscountValue { get; set; }
    public DateTime ExpiryDate { get; set; }
    public ICollection<OrderCoupon> Orders { get; set; } = new List<OrderCoupon>();
}

public sealed class OrderCoupon
{
    public int OrderCouponId { get; set; }
    public int OrderId { get; set; }
    public int CouponId { get; set; }
    public decimal DiscountAmount { get; set; }
    public Order Order { get; set; } = null!;
    public Coupon Coupon { get; set; } = null!;
}

public sealed class Delivery
{
    public int DeliveryId { get; set; }
    public int OrderId { get; set; }
    public int DeliveryPersonId { get; set; }
    public string DeliveryStatus { get; set; } = string.Empty;
    public Order Order { get; set; } = null!;
    public User DeliveryPerson { get; set; } = null!;
}

public sealed class DeliverySlot
{
    public int SlotId { get; set; }
    public int StoreId { get; set; }
    public TimeOnly StartTime { get; set; }
    public TimeOnly EndTime { get; set; }
    public int Capacity { get; set; }
    public Store Store { get; set; } = null!;
}

public sealed class Review
{
    public int ReviewId { get; set; }
    public int CustomerId { get; set; }
    public int ProductId { get; set; }
    public int Rating { get; set; }
    public string? Comments { get; set; }
    public Customer Customer { get; set; } = null!;
    public Product Product { get; set; } = null!;
}

public sealed class Notification
{
    public int NotificationId { get; set; }
    public int UserId { get; set; }
    public string Title { get; set; } = string.Empty;
    public string Message { get; set; } = string.Empty;
    public bool IsRead { get; set; }
    public User User { get; set; } = null!;
}

public sealed class Refund
{
    public int RefundId { get; set; }
    public int PaymentId { get; set; }
    public int OrderId { get; set; }
    public decimal RefundAmount { get; set; }
    public string RefundStatus { get; set; } = string.Empty;
    public Payment Payment { get; set; } = null!;
    public Order Order { get; set; } = null!;
}
