using Microsoft.AspNetCore.Mvc;

namespace SuperMarket.API.Controllers;

[Route("api/v1/customers")]
public sealed class CustomerController : ApiControllerBase
{
    [HttpGet("profile")]
    public IActionResult GetProfile() => NotImplementedEndpoint();

    [HttpPut("profile")]
    public IActionResult UpdateProfile() => NotImplementedEndpoint();

    [HttpGet("addresses")]
    public IActionResult GetAddresses() => NotImplementedEndpoint();

    [HttpPost("addresses")]
    public IActionResult AddAddress() => NotImplementedEndpoint();

    [HttpPut("addresses/{addressId:int}")]
    public IActionResult UpdateAddress([FromRoute] int addressId) => NotImplementedEndpoint();

    [HttpDelete("addresses/{addressId:int}")]
    public IActionResult DeleteAddress([FromRoute] int addressId) => NotImplementedEndpoint();
}
