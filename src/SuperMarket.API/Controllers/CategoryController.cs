using Microsoft.AspNetCore.Mvc;

namespace SuperMarket.API.Controllers;

[Route("api/v1/categories")]
public sealed class CategoryController : ApiControllerBase
{
    [HttpGet]
    public IActionResult GetCategories() => NotImplementedEndpoint();

    [HttpGet("{categoryId:int}/products")]
    public IActionResult GetCategoryProducts([FromRoute] int categoryId) => NotImplementedEndpoint();
}
