using Microsoft.AspNetCore.Mvc;

namespace SuperMarket.API.Controllers;

[Route("api/v1/payments")]
public sealed class PaymentController : ApiControllerBase
{
    [HttpPost("initiate")]
    public IActionResult InitiatePayment() => NotImplementedEndpoint();

    [HttpPost("verify")]
    public IActionResult VerifyPayment() => NotImplementedEndpoint();

    [HttpPost("webhook")]
    public IActionResult PaymentWebhook() => NotImplementedEndpoint();

    [HttpGet("{paymentId:int}")]
    public IActionResult GetPaymentStatus([FromRoute] int paymentId) => NotImplementedEndpoint();

    [HttpPost("{paymentId:int}/refund")]
    public IActionResult RequestRefund([FromRoute] int paymentId) => NotImplementedEndpoint();
}
