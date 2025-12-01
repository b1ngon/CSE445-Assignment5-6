using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication
{
    public partial class Logout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Clear session
            Session.Clear();
            Session.Abandon();

            // Clear login cookie
            if (Request.Cookies["LastLoginTime"] != null)
            {
                HttpCookie cookie = new HttpCookie("LastLoginTime");
                cookie.Expires = DateTime.Now.AddDays(-1);  // delete cookie
                Response.Cookies.Add(cookie);
            }

            // Redirect to login
            Response.Redirect("Login.aspx");
        }
    }
}