using Microsoft.AspNetCore.Mvc;

namespace SuperMarket.API.Controllers;

[Route("api/v1/cart")]
public sealed class CartController : ApiControllerBase
{
    [HttpGet]
    public IActionResult GetCart() => NotImplementedEndpoint();

    [HttpPost("items")]
    public IActionResult AddItem() => NotImplementedEndpoint();

    [HttpPut("items/{cartItemId:int}")]
    public IActionResult UpdateItem([FromRoute] int cartItemId) => NotImplementedEndpoint();

    [HttpDelete("items/{cartItemId:int}")]
    public IActionResult RemoveItem([FromRoute] int cartItemId) => NotImplementedEndpoint();

    [HttpDelete("clear")]
    public IActionResult ClearCart() => NotImplementedEndpoint();
}
