using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication.TryIt
{
    public partial class Number2WordsTryIt : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlResult.Visible = false;
            }
        }

        /// <summary>
        /// Convert button click: Calls the Number2Words web service
        /// </summary>
        protected void btnConvert_Click(object sender, EventArgs e)
        {
            try
            {
                // Parse the input number
                int number;
                if (!int.TryParse(txtNumber.Text.Trim(), out number))
                {
                    ShowError("Please enter a valid integer.");
                    return;
                }

                
                string result = ConvertNumberToWords(number);

                // Display the result
                ShowSuccess($"\"{result}\"");
            }
            catch (Exception ex)
            {
                ShowError($"Error calling service: {ex.Message}");
            }
        }

        /// <summary>
        /// Clear button click: Resets the form
        /// </summary>
        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtNumber.Text = "";
            pnlResult.Visible = false;
        }

        /// <summary>
        /// Shows success result
        /// </summary>
        private void ShowSuccess(string message)
        {
            pnlResult.Visible = true;
            pnlResult.CssClass = "result-box success";
            lblResult.Text = message;
        }

        /// <summary>
        /// Shows error message
        /// </summary>
        private void ShowError(string message)
        {
            pnlResult.Visible = true;
            pnlResult.CssClass = "result-box error";
            lblResult.Text = message;
        }

        /// <summary>
        /// Local implementation of Number2Words
        /// REPLACE THIS with actual web service call
        /// </summary>
        private string ConvertNumberToWords(int number)
        {
            if (number == 0)
                return "zero";

            if (number < 0)
                return "negative " + ConvertNumberToWords(Math.Abs(number));

            string[] ones = { "", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine" };
            string[] teens = { "ten", "eleven", "twelve", "thirteen", "fourteen", "fifteen", "sixteen", "seventeen", "eighteen", "nineteen" };
            string[] tens = { "", "", "twenty", "thirty", "forty", "fifty", "sixty", "seventy", "eighty", "ninety" };

            string words = "";

            if ((number / 1000000) > 0)
            {
                words += ConvertNumberToWords(number / 1000000) + " million ";
                number %= 1000000;
            }

            if ((number / 1000) > 0)
            {
                words += ConvertNumberToWords(number / 1000) + " thousand ";
                number %= 1000;
            }

            if ((number / 100) > 0)
            {
                words += ConvertNumberToWords(number / 100) + " hundred ";
                number %= 100;
            }

            if (number > 0)
            {
                if (words != "")
                    words += "";

                if (number < 10)
                    words += ones[number];
                else if (number < 20)
                    words += teens[number - 10];
                else
                {
                    words += tens[number / 10];
                    if ((number % 10) > 0)
                        words += "-" + ones[number % 10];
                }
            }

            return words.Trim();
        }
    }
}