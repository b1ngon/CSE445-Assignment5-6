using Assignment5_Library;
using System;
using System.Web.UI;

namespace WebApplication
{
    public partial class _Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string hash = HashingService.ComputeHash("Cse445!");
                Response.Write("TA Password Hash: " + hash);
            }
        }
        protected void btnMemberPage_Click(object sender, EventArgs e)
        {
            Response.Redirect("Member.aspx");
        }

        protected void btnStaffPage_Click(object sender, EventArgs e)
        {
            Response.Redirect("Staff.aspx");
        }

        protected void btnDllPage_Click(object sender, EventArgs e)
        {
            Response.Redirect("TryIt/DllLibraryTest.aspx");
        }

        protected void btnDougWebService(object sender, EventArgs e)
        {
            Response.Redirect("TryIt/DougWebService.aspx");
        }

        protected void btnDougServiceDirectory_Click(object sender, EventArgs e)
        {
            Response.Redirect("DougServiceDirectory.aspx");
        }
        protected void btnBarryGlobalStats_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/TryIt/GlobalStatsTryIt.aspx");
        }

        protected void btnBarryCaptcha_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/TryIt/CaptchaTryIt.aspx");
        }

        protected void btnBarryNumber2Words_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/TryIt/Number2WordsTryIt.aspx");
        }
    }
}
