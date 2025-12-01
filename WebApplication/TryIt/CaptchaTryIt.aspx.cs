using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication.TryIt
{
    public partial class CaptchaTryIt : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlResult.Visible = false;
            }
        }

        /// <summary>
        /// Validate button click: Tests the ValidateCaptcha() method
        /// </summary>
        protected void btnValidate_Click(object sender, EventArgs e)
        {
            // Call the user control's ValidateCaptcha method
            bool isValid = Captcha1.ValidateCaptcha();

            // Display result
            pnlResult.Visible = true;

            if (isValid)
            {
                // Success - correct answer
                pnlResult.CssClass = "result-box success";
                lblResultTitle.Text = "Validation Successful!";
                lblResultMessage.Text = "You correctly answered the math problem. " +
                    "Your answer is correct!<br/><br/>" +
                    "<strong>ValidateCaptcha()</strong> method returned: <code>true</code><br/><br/>" +
                    "This captcha can now be used to allow user registration or form submission.";
            }
            else
            {
                // Failure - incorrect or invalid answer
                pnlResult.CssClass = "result-box error";
                lblResultTitle.Text = "Validation Failed";
                lblResultMessage.Text = "The answer was incorrect or invalid. A new question has been generated. Please try again.<br/><br/>" +
                    "<strong>ValidateCaptcha()</strong> method returned: <code>false</code><br/><br/>" +
                    "In a real registration form, the user would not be allowed to proceed until the captcha is solved correctly.";
            }
        }

        /// <summary>
        /// Reset button click: Clears results and generates new captcha
        /// </summary>
        protected void btnReset_Click(object sender, EventArgs e)
        {
            // Reset the captcha control (generates new question)
            Captcha1.ResetCaptcha();

            // Hide result panel
            pnlResult.Visible = false;
        }
    }
}