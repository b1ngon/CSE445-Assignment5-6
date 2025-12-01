<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="GlobalStatsTryIt.aspx.cs" Inherits="WebApplication.TryIt.GlobalStatsTryIt" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Global.asax Event Handler Test</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            background-color: #f5f5f5;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        h1 {
            color: #0066cc;
            border-bottom: 2px solid #0066cc;
            padding-bottom: 10px;
        }
        .info-box {
            background-color: #e8f4f8;
            padding: 20px;
            border-left: 5px solid #0066cc;
            margin: 20px 0;
            border-radius: 5px;
        }
        .stat-item {
            padding: 10px;
            margin: 10px 0;
            background-color: #f9f9f9;
            border: 1px solid #ddd;
            border-radius: 5px;
        }
        .stat-label {
            font-weight: bold;
            color: #333;
        }
        .stat-value {
            color: #0066cc;
            font-size: 18px;
        }
        .btn {
            padding: 10px 20px;
            font-size: 16px;
            cursor: pointer;
            margin: 10px 5px;
            background-color: #0066cc;
            color: white;
            border: none;
            border-radius: 5px;
        }
        .btn:hover {
            background-color: #0052a3;
        }
        .back-link {
            display: inline-block;
            margin-top: 20px;
            color: #0066cc;
            text-decoration: none;
        }
        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>🔧 Global.asax Event Handler Test</h1>
            
            <div class="info-box">
                <h3>Component Information</h3>
                <p><strong>Provider:</strong> Barry</p>
                <p><strong>Component Type:</strong> Global.asax Event Handlers</p>
                <p><strong>Description:</strong> Tests Application_Start and Session_Start event handlers that track visitor statistics</p>
            </div>

            <h2>Application-Level Statistics</h2>
            
            <div class="stat-item">
                <span class="stat-label">Total Visitors (All Sessions):</span><br />
                <span class="stat-value">
                    <asp:Label ID="lblVisitorCount" runat="server"></asp:Label>
                </span>
            </div>

            <div class="stat-item">
                <span class="stat-label">Active Sessions (Current):</span><br />
                <span class="stat-value">
                    <asp:Label ID="lblActiveSessions" runat="server"></asp:Label>
                </span>
            </div>

            <div class="stat-item">
                <span class="stat-label">Application Start Time:</span><br />
                <span class="stat-value">
                    <asp:Label ID="lblStartTime" runat="server"></asp:Label>
                </span>
            </div>

            <div class="stat-item">
                <span class="stat-label">Application Uptime:</span><br />
                <span class="stat-value">
                    <asp:Label ID="lblUptime" runat="server"></asp:Label>
                </span>
            </div>

            <h2>Current Session Information</h2>
            
            <div class="stat-item">
                <span class="stat-label">Session ID:</span><br />
                <span class="stat-value">
                    <asp:Label ID="lblSessionID" runat="server"></asp:Label>
                </span>
            </div>

            <div class="stat-item">
                <span class="stat-label">Session Start Time:</span><br />
                <span class="stat-value">
                    <asp:Label ID="lblSessionStartTime" runat="server"></asp:Label>
                </span>
            </div>

            <div class="stat-item">
                <span class="stat-label">Session Duration:</span><br />
                <span class="stat-value">
                    <asp:Label ID="lblSessionDuration" runat="server"></asp:Label>
                </span>
            </div>

            <div style="margin-top: 20px;">
                <asp:Button ID="btnRefresh" runat="server" Text="🔄 Refresh Statistics" 
                    CssClass="btn" OnClick="btnRefresh_Click" />
            </div>

            <div class="info-box" style="margin-top: 30px; background-color: #fff9e6; border-left-color: #ff9900;">
                <h3>Testing Instructions</h3>
                <ol>
                    <li>The <strong>Total Visitors</strong> counter increments each time a new session starts (tracked in Session_Start)</li>
                    <li>The <strong>Application Start Time</strong> is set when the application first starts (tracked in Application_Start)</li>
                    <li>Open this page in a different browser or incognito window to see the visitor count increase</li>
                    <li>Click "Refresh Statistics" to see updated values</li>
                    <li>Session timeout is typically 20 minutes of inactivity</li>
                </ol>
            </div>

            <a href="../Default.aspx" class="back-link">← Back to Home</a>
        </div>
    </form>
</body>
</html>