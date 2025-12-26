using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Services;
using System.IO;

namespace WebApp
{
    public partial class kyc : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static string GetMenuData()
        {
            try
            {
                string filePath = HttpContext.Current.Server.MapPath("~/App_Data/menu.json");
                string jsonData = File.ReadAllText(filePath);
                return jsonData;
            }
            catch (Exception ex)
            {
                return "{\"error\": \"" + ex.Message + "\"}";
            }
        }
    }
}