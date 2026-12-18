using Microsoft.AspNetCore.Mvc;

namespace SuperMarket.API.Controllers;

[ApiController]
public abstract class ApiControllerBase : ControllerBase
{
    protected IActionResult NotImplementedEndpoint() => Problem(
        statusCode: StatusCodes.Status501NotImplemented,
        title: "Not implemented",
        detail: "The route is defined, but its application handler has not been implemented.");
}
