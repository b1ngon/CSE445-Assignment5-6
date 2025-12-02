<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WileyServiceDirectory.aspx.cs" Inherits="WebApplication.WileyServiceDirectory" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Wiley's Service Directory</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f5f5f5;
        }
        .container {
            max-width: 1400px;
            margin: 0 auto;
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        h1 {
            color: #d9534f;
            border-bottom: 3px solid #d9534f;
            padding-bottom: 10px;
        }
        .info-box {
            background-color: #f9f2f4;
            padding: 15px;
            border-left: 5px solid #d9534f;
            margin: 20px 0;
            border-radius: 5px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        th {
            background-color: #d9534f;
            color: white;
            padding: 12px;
            text-align: left;
            font-weight: bold;
        }
        td {
            padding: 10px;
            border: 1px solid #ddd;
            vertical-align: top;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #f2dede;
        }
        .tryit-link {
            color: white;
            background-color: #28a745;
            padding: 6px 12px;
            text-decoration: none;
            border-radius: 4px;
            font-weight: bold;
            display: inline-block;
        }
        .tryit-link:hover {
            background-color: #218838;
        }
        .back-link {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            background-color: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
        }
        .back-link:hover {
            background-color: #5a6268;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>📚 Wiley's Service Directory</h1>
            
            <div class="info-box">
                <h3>Developer Information</h3>
                <p><strong>Provider:</strong> Wiley Phillips</p>
                <p><strong>Assignment:</strong> Assignment 6 - Individual Components</p>
                <p><strong>Status:</strong> Integrated into Member Page</p>
            </div>

            <h2>Component Directory</h2>
            
            <table>
                <thead>
                    <tr>
                        <th>Provider</th>
                        <th>Component Type</th>
                        <th>Inputs / Parameters</th>
                        <th>Outputs / Return</th>
                        <th>Description & Resources</th>
                        <th>TryIt</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>Wiley</td>
                        <td>User Control (.ascx)<br />LoginControl</td>
                        <td>
                            <strong>Username:</strong> String<br />
                            <strong>Password:</strong> String
                        </td>
                        <td>
                            Creates cookie and redirects on success.<br />
                            Error message on failure.
                        </td>
                        <td>
                            <strong>Login System:</strong> Handles user authentication and session management.<br />
                            <em>Resources: Login.aspx, Login.aspx.cs</em>
                        </td>
                        <td><a href="Member.aspx" class="tryit-link">Test</a></td>
                    </tr>

                    <tr>
                        <td>Wiley</td>
                        <td>Data Management<br />HttpCookie</td>
                        <td>Username and Timestamp strings</td>
                        <td>Cookie file (Expires in 1 day)</td>
                        <td>
                            <strong>CurrentCookie:</strong> Stores login status to persist session.<br />
                            <em>Used in Default.aspx.cs and Member verification.</em>
                        </td>
                        <td><a href="Member.aspx" class="tryit-link">Test</a></td>
                    </tr>

                    <tr>
                        <td>Wiley</td>
                        <td>WCF Service (.svc)<br />TempConverter</td>
                        <td>
                            <strong>c2f:</strong> int c<br />
                            <strong>f2c:</strong> int f
                        </td>
                        <td>int (converted temp)</td>
                        <td>
                            <strong>TempConverter Service:</strong> Provides temperature conversion functions.<br />
                            <em>Resources: Service1.svc.cs</em>
                        </td>
                        <td><a href="Member.aspx" class="tryit-link">Test</a></td>
                    </tr>
                </tbody>
            </table>

            <div class="info-box" style="margin-top: 30px; background-color: #fff3cd; border-left-color: #ffc107;">
                <h3>Testing Instructions</h3>
                <p>All services are located on the <strong>Member Page</strong>.</p>
                <ul>
                    <li>You must be sign up then log in with signed up credentials to access the Member Page.</li>
                    <strong>YOU CAN'T ACCESS USING TA Cse445! THAT WILL GIVE STAFF PAGE NOT MEMBER</strong>
                    <li>The Temperature Converter and Cookie validation are integrated there.</li>
                </ul>
            </div>

            <a href="Default.aspx" class="back-link">← Back to Home</a>
        </div>
    </form>
</body>
</html>