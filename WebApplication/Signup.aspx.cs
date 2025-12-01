using Assignment5_Library;
using System;
using System.Linq;
using System.Web.UI;
using System.Xml.Linq;
using WebApplication.UserControls;

namespace WebApplication
{
    public partial class Signup : Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
        }
        protected void btnSignup_Click(object sender, EventArgs e)
        {
            if (!CaptchaControl1.ValidateCaptcha())
            {
                lblSignupMessage.Text = "Incorrect captcha. Please try again.";
                return;
            }

            string username = txtNewUsername.Text.Trim();
            string email = txtEmail.Text.Trim();
            string password = txtNewPassword.Text;
            string confirm = txtConfirmPassword.Text;

            if (string.IsNullOrEmpty(username) ||
                string.IsNullOrEmpty(password) ||
                string.IsNullOrEmpty(confirm))
            {
                lblSignupMessage.Text = "Username and both password fields are required.";
                return;
            }

            if (password != confirm)
            {
                lblSignupMessage.Text = "Passwords do not match.";
                return;
            }

            // TODO: validate your Captcha user control here

            string memberPath = Server.MapPath("~/App_Data/Member.xml");
            XDocument doc = XDocument.Load(memberPath);

            // Check if username already exists
            bool exists = doc.Root
                             .Elements("Member")
                             .Any(m => (string)m.Element("Username") == username);

            if (exists)
            {
                lblSignupMessage.Text = "That username is already taken.";
                return;
            }

            // Hash password using your DLL (required by spec :contentReference[oaicite:0]{index=0})
            string hash = HashingService.ComputeHash(password);

            // Create the new <Member> item (this is the "add item" to Member.xml)
            XElement newMember = new XElement("Member",
                new XElement("Username", username),
                new XElement("PasswordHash", hash),
                new XElement("Email", email)
            );

            doc.Root.Add(newMember);
            doc.Save(memberPath);

            lblSignupMessage.ForeColor = System.Drawing.Color.Green;
            lblSignupMessage.Text = "Signup successful! You can now log in.";

            // Optionally redirect after a successful signup:
            // Response.Redirect("Login.aspx");
        }
    }
}
