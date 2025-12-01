using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication.TryIt
{
    public partial class GlobalStatsTryIt : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStatistics();
            }
        }

        /// <summary>
        /// Loads and displays all application and session statistics
        /// </summary>
        private void LoadStatistics()
        {
            // Application-level statistics (from Global.asax Application_Start)
            lblVisitorCount.Text = Application["VisitorCount"]?.ToString() ?? "0";
            lblActiveSessions.Text = Application["ActiveSessions"]?.ToString() ?? "0";

            // Application start time
            if (Application["StartTime"] != null)
            {
                DateTime startTime = (DateTime)Application["StartTime"];
                lblStartTime.Text = startTime.ToString("MM/dd/yyyy hh:mm:ss tt");

                // Calculate uptime
                TimeSpan uptime = DateTime.Now - startTime;
                lblUptime.Text = $"{uptime.Days} days, {uptime.Hours} hours, {uptime.Minutes} minutes, {uptime.Seconds} seconds";
            }
            else
            {
                lblStartTime.Text = "Not available";
                lblUptime.Text = "Not available";
            }

            // Session-level statistics
            lblSessionID.Text = Session.SessionID;

            // Session start time (from Global.asax Session_Start)
            if (Session["SessionStartTime"] != null)
            {
                DateTime sessionStart = (DateTime)Session["SessionStartTime"];
                lblSessionStartTime.Text = sessionStart.ToString("MM/dd/yyyy hh:mm:ss tt");

                // Calculate session duration
                TimeSpan duration = DateTime.Now - sessionStart;
                lblSessionDuration.Text = $"{duration.Hours} hours, {duration.Minutes} minutes, {duration.Seconds} seconds";
            }
            else
            {
                lblSessionStartTime.Text = "Not available";
                lblSessionDuration.Text = "Not available";
            }
        }

        /// <summary>
        /// Refresh button click handler
        /// </summary>
        protected void btnRefresh_Click(object sender, EventArgs e)
        {
            LoadStatistics();
        }
    }
}