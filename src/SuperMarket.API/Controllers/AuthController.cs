using Microsoft.AspNetCore.Mvc;

namespace SuperMarket.API.Controllers;

[Route("api/v1/auth")]
public sealed class AuthController : ApiControllerBase
{
    [HttpPost("register")]
    public IActionResult Register() => NotImplementedEndpoint();

    [HttpPost("login")]
    public IActionResult Login() => NotImplementedEndpoint();

    [HttpPost("verify-otp")]
    public IActionResult VerifyOtp() => NotImplementedEndpoint();

    [HttpPost("refresh-token")]
    public IActionResult RefreshToken() => NotImplementedEndpoint();

    [HttpPost("forgot-password")]
    public IActionResult ForgotPassword() => NotImplementedEndpoint();

    [HttpPost("reset-password")]
    public IActionResult ResetPassword() => NotImplementedEndpoint();

    [HttpPost("logout")]
    public IActionResult Logout() => NotImplementedEndpoint();
}
