using Microsoft.AspNetCore.Mvc;

namespace SuperMarket.API.Controllers;

[Route("api/v1/admin")]
public sealed class AdminController : ApiControllerBase
{
    [HttpPost("products")]
    public IActionResult CreateProduct() => NotImplementedEndpoint();

    [HttpPut("products/{productId:int}")]
    public IActionResult UpdateProduct([FromRoute] int productId) => NotImplementedEndpoint();

    [HttpDelete("products/{productId:int}")]
    public IActionResult DeactivateProduct([FromRoute] int productId) => NotImplementedEndpoint();

    [HttpPost("inventory/adjust")]
    public IActionResult AdjustInventory() => NotImplementedEndpoint();

    [HttpGet("inventory")]
    public IActionResult GetInventory() => NotImplementedEndpoint();

    [HttpGet("inventory/low-stock")]
    public IActionResult GetLowStockInventory() => NotImplementedEndpoint();

    [HttpPost("purchases")]
    public IActionResult CreatePurchaseOrder() => NotImplementedEndpoint();

    [HttpPost("goods-receipts")]
    public IActionResult ReceiveGoods() => NotImplementedEndpoint();

    [HttpGet("reports/sales")]
    public IActionResult GetSalesReport() => NotImplementedEndpoint();
}
