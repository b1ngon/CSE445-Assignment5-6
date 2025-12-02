using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication
{
    public partial class Member : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // 1. SECURITY CHECK (Matches your Login.aspx.cs logic)
            // If the session is null or the role isn't member, kick them out.
            if (Session["role"] == null || Session["role"].ToString() != "member")
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                // 2. WELCOME MESSAGE (Uses Session data set by Login.aspx)
                string username = Session["username"] as string;
                lblWelcome.Text = "Welcome, " + username + "! (Member)";

                // 3. LAST LOGIN (Uses Cookie set by Login.aspx)
                HttpCookie lastLoginCookie = Request.Cookies["LastLoginTime"];
                if (lastLoginCookie != null)
                {
                    lblLastLogin.Text = "Last login: " + lastLoginCookie.Value;
                }
                else
                {
                    lblLastLogin.Text = "This is your first login.";
                }
            }
        }

        // --- SERVICE METHODS (From Project 5) ---

        protected void ButtonCF_Click(object sender, EventArgs e)
        {
            try
            {
                // Connect to the WCF Service
                // NOTE: Ensure you added "Service Reference" named "ServiceReference1"
                ServiceReference1.Service1Client prxy = new ServiceReference1.Service1Client();

                int c = int.Parse(LabelCF.Text);
                int f = prxy.c2f(c);

                ResultCF.Text = f.ToString() + " °F";
            }
            catch (FormatException)
            {
                ResultCF.Text = "Error: Input must be an integer";
            }
            catch (Exception ex)
            {
                ResultCF.Text = "Error: " + ex.Message;
            }
        }

        protected void ButtonFC_Click(object sender, EventArgs e)
        {
            try
            {
                ServiceReference1.Service1Client prxy = new ServiceReference1.Service1Client();

                int f = int.Parse(LabelFC.Text);
                int c = prxy.f2c(f);

                ResultFC.Text = c.ToString() + " °C";
            }
            catch (FormatException)
            {
                ResultFC.Text = "Error: Input must be an integer";
            }
            catch (Exception ex)
            {
                ResultFC.Text = "Error: " + ex.Message;
            }
        }
    }
}