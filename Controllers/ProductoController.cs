using _1_RecuperacionDatos.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;

namespace _1_RecuperacionDatos.Controllers
{
    public class ProductoController : Controller
    {
        private readonly string conexion;

        public ProductoController(IConfiguration configuration)
        {
            conexion = configuration.GetConnectionString("conexion");
        }

        IEnumerable<Product> listProducts(string ProductName)
        { 
            IEnumerable<Product> temporal = new List<Product>();

            using (SqlConnection con = new SqlConnection(conexion))
            {
                con.Open();
                SqlCommand command = new SqlCommand("sp_list_products_by_name");
                command.CommandType = System.Data.CommandType.StoredProcedure;
                command.Parameters.AddWithValue("@ProductName", ProductName);
                using (SqlDataReader reader = command.ExecuteReader()) 
                {
                    while (reader.Read()) 
                    {
                        Product product = new Product
                        { 
                            ProductID = reader.GetInt32(0),
                            ProductName = reader.GetString(1),
                            CompanyName = reader.GetString(2),
                            CategoryName = reader.GetString(3),
                            UnitPrice = reader.GetDecimal(4),                            
                            UnitsInStock = reader.GetInt16(5), //va Int16 porque es SmallInt
                        };

                        temporal.Append(product); //es Append porque es IEnumerable
                    }
                }
            }

            return temporal;
        }
        
        public async Task<IActionResult> Index(string ProductName = "") 
        { 
            IEnumerable<Product> products = listProducts(ProductName);
            return View(await Task.Run(() => products));
        }
        public IActionResult Index()
        {
            return View();
        }
    }
}
