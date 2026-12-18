using Microsoft.AspNetCore.Mvc;

namespace SuperMarket.API.Controllers;

[Route("api/v1/orders")]
public sealed class OrderController : ApiControllerBase
{
    [HttpPost("checkout")]
    public IActionResult Checkout() => NotImplementedEndpoint();

    [HttpPost]
    public IActionResult PlaceOrder() => NotImplementedEndpoint();

    [HttpGet]
    public IActionResult GetOrderHistory() => NotImplementedEndpoint();

    [HttpGet("{orderId:int}")]
    public IActionResult GetOrder([FromRoute] int orderId) => NotImplementedEndpoint();

    [HttpPut("{orderId:int}/cancel")]
    public IActionResult CancelOrder([FromRoute] int orderId) => NotImplementedEndpoint();

    [HttpGet("{orderId:int}/track")]
    public IActionResult TrackOrder([FromRoute] int orderId) => NotImplementedEndpoint();

    [HttpPost("{orderId:int}/reorder")]
    public IActionResult Reorder([FromRoute] int orderId) => NotImplementedEndpoint();
}
