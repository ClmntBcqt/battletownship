using System.Reflection;
using Microsoft.AspNetCore.Mvc;

namespace Clementbq.BattleTownship.Controllers;

[ApiController]
[Route("[controller]")]
public class InfoController : Controller
{
    [HttpGet("version")]
    public IActionResult GetInfo()
    {
        var version = GetType().Assembly.GetName().Version!.ToString(3);
        return Ok(version);
    }
}