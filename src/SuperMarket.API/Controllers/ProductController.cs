using Microsoft.AspNetCore.Mvc;

namespace SuperMarket.API.Controllers;

[Route("api/v1/products")]
public sealed class ProductController : ApiControllerBase
{
    [HttpGet]
    public IActionResult GetProducts() => NotImplementedEndpoint();

    [HttpGet("{productId:int}")]
    public IActionResult GetProduct([FromRoute] int productId) => NotImplementedEndpoint();

    [HttpGet("search")]
    public IActionResult SearchProducts() => NotImplementedEndpoint();

    [HttpGet("featured")]
    public IActionResult GetFeaturedProducts() => NotImplementedEndpoint();

    [HttpGet("offers")]
    public IActionResult GetOffers() => NotImplementedEndpoint();
}
