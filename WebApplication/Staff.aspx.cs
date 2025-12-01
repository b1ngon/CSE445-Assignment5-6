using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace WebApplication
{
    public partial class Staff : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Restrict to staff role
            if (Session["role"] == null || Session["role"].ToString() != "staff")
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                string username = Session["username"] as string;
                lblStaffWelcome.Text = "Welcome, " + username + " (Staff)";

                HttpCookie lastLoginCookie = Request.Cookies["LastLoginTime"];
                if (lastLoginCookie != null)
                {
                    lblStaffLastLogin.Text = "Last login: " + lastLoginCookie.Value;
                }
                else
                {
                    lblStaffLastLogin.Text = "This is your first login.";
                }

                BindMembersGrid();
            }
        }

        private void BindMembersGrid()
        {
            string path = Server.MapPath("~/App_Data/Member.xml");
            XDocument doc = XDocument.Load(path);

            var data = doc.Root
                          .Elements("Member")
                          .Select(m => new
                          {
                              Username = (string)m.Element("Username"),
                              Email = (string)m.Element("Email")
                          })
                          .ToList();

            gvMembers.DataSource = data;
            gvMembers.DataBind();
        }
    }
}