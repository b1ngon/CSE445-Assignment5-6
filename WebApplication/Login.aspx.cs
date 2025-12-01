using Assignment5_Library;
using System;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Xml.Linq;

namespace WebApplication
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // if already logged in, bounce them to the right page
            if (!IsPostBack && Session["role"] != null)
            {
                string role = Session["role"].ToString();
                if (role == "staff")
                {
                    Response.Redirect("Staff.aspx");
                }
                else if (role == "member")
                {
                    Response.Redirect("Member.aspx");
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                lblMessage.Text = "Please enter both username and password.";
                return;
            }

            // Hash the input password using your DLL
            string inputHash = HashingService.ComputeHash(password);

            // 1) Try staff (TA) first
            bool isStaff = CheckUser(
                xmlPath: "~/App_Data/Staff.xml",
                elementName: "Staff",
                username: username,
                passwordHash: inputHash);

            bool isMember = false;

            if (!isStaff)
            {
                // 2) If not staff, try member
                isMember = CheckUser(
                    xmlPath: "~/App_Data/Member.xml",
                    elementName: "Member",
                    username: username,
                    passwordHash: inputHash);
            }

            if (!isStaff && !isMember)
            {
                lblMessage.Text = "Invalid username or password.";
                return;
            }

            // Successful login
            Session["username"] = username;
            Session["role"] = isStaff ? "staff" : "member";

            // Save last login time in cookie
            HttpCookie lastLoginCookie = new HttpCookie("LastLoginTime");
            lastLoginCookie.Value = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss");
            lastLoginCookie.Expires = DateTime.Now.AddDays(7); // 1 week
            Response.Cookies.Add(lastLoginCookie);

            // Redirect based on role
            if (isStaff)
            {
                Response.Redirect("Staff.aspx");
            }
            else
            {
                Response.Redirect("Member.aspx");
            }
        }

        /// <summary>
        /// Checks the given XML file for a user with the given username and password hash.
        /// </summary>
        private bool CheckUser(string xmlPath, string elementName, string username, string passwordHash)
        {
            try
            {
                string path = Server.MapPath(xmlPath);
                XDocument doc = XDocument.Load(path);

                // elementName = "Staff" or "Member"
                var user = doc.Root
                              .Elements(elementName)
                              .FirstOrDefault(u =>
                                  (string)u.Element("Username") == username &&
                                  (string)u.Element("PasswordHash") == passwordHash);

                return user != null;
            }
            catch
            {
                // If there's any issue reading XML, treat as no match
                return false;
            }
        }
    }
}
