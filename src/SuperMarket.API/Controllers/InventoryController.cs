using Microsoft.AspNetCore.Mvc;

namespace SuperMarket.API.Controllers;

[Route("api/v1/inventory")]
public sealed class InventoryController : ApiControllerBase
{
    [HttpGet]
    public IActionResult GetInventory() => NotImplementedEndpoint();

    [HttpGet("low-stock")]
    public IActionResult GetLowStockInventory() => NotImplementedEndpoint();

    [HttpPost("adjust")]
    public IActionResult AdjustInventory() => NotImplementedEndpoint();
}
