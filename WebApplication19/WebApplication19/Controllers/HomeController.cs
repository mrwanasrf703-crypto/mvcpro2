using Microsoft.AspNetCore.Mvc;
using WebApplication19.Models;

namespace WebApplication19.Controllers
{
    public class HomeController : Controller
    {
        private readonly requestsContext _context;

        public HomeController(requestsContext context)
        {
            _context = context;
        }

        [HttpGet]
        public IActionResult Index2()
        {
            return View("~/Views/Add/Index.cshtml");
        }

        [HttpPost]
        public IActionResult Add(Info info)
        {
            _context.Infos.Add(info);
            _context.SaveChanges();

            return Content("Data Saved Successfully");
        }
    }
}