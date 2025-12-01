<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BarryServiceDirectory.aspx.cs" Inherits="WebApplication.BarryServiceDirectory" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Barry's Service Directory</title>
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
            color: #0066cc;
            border-bottom: 3px solid #0066cc;
            padding-bottom: 10px;
        }
        .info-box {
            background-color: #e8f4f8;
            padding: 15px;
            border-left: 5px solid #0066cc;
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
            background-color: #0066cc;
            color: white;
            padding: 12px;
            text-align: left;
            font-weight: bold;
        }
        td {
            padding: 10px;
            border: 1px solid #ddd;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #e8f4f8;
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
            <h1>📚 Barry's Service Directory</h1>
            
            <div class="info-box">
                <h3>Developer Information</h3>
                <p><strong>Provider:</strong> Barry</p>
                <p><strong>Assignment:</strong> Assignment 5 - Individual Components</p>
                <p><strong>Components Developed:</strong> 3 components (Global.asax, CaptchaControl, Number2Words Service)</p>
            </div>

            <h2>Component Directory</h2>
            
            <table>
                <thead>
                    <tr>
                        <th>Provider</th>
                        <th>Component Type</th>
                        <th>Operation/Method</th>
                        <th>Parameters</th>
                        <th>Return Type</th>
                        <th>Description</th>
                        <th>TryIt</th>
                    </tr>
                </thead>
                <tbody>
                    <!-- Component 1: Global.asax - Application_Start -->
                    <tr>
                        <td>Barry</td>
                        <td>Global.asax</td>
                        <td>Application_Start</td>
                        <td>N/A (event handler)</td>
                        <td>void</td>
                        <td>Initializes application-level visitor counter and application start time tracking</td>
                        <td><a href="TryIt/GlobalStatsTryIt.aspx" class="tryit-link">Test</a></td>
                    </tr>

                    <!-- Component 1b: Global.asax - Session_Start -->
                    <tr>
                        <td>Barry</td>
                        <td>Global.asax</td>
                        <td>Session_Start</td>
                        <td>N/A (event handler)</td>
                        <td>void</td>
                        <td>Increments visitor counter when new user session begins</td>
                        <td><a href="TryIt/GlobalStatsTryIt.aspx" class="tryit-link">Test</a></td>
                    </tr>

                    <!-- Component 2: CaptchaControl -->
                    <tr>
                        <td>Barry</td>
                        <td>User Control (.ascx)</td>
                        <td>CaptchaControl</td>
                        <td>None (displays challenge)</td>
                        <td>bool (ValidateCaptcha method)</td>
                        <td>Displays random math problem captcha for user verification during registration</td>
                        <td><a href="TryIt/CaptchaTryIt.aspx" class="tryit-link">Test</a></td>
                    </tr>

                    <!-- Component 3: Number2Words Web Service -->
                    <tr>
                        <td>Barry</td>
                        <td>Web Service (.asmx)</td>
                        <td>Number2Words</td>
                        <td>number: int</td>
                        <td>string</td>
                        <td>Converts numeric value to English word representation (e.g., 123 → "one hundred twenty-three")</td>
                        <td><a href="TryIt/Number2WordsTryIt.aspx" class="tryit-link">Test</a></td>
                    </tr>
                </tbody>
            </table>

            <div class="info-box" style="margin-top: 30px; background-color: #fff9e6; border-left-color: #ff9900;">
                <h3>Testing Instructions</h3>
                <p>Click the "Test" link in each row to access the TryIt page for that component.</p>
                <ul>
                    <li><strong>Global Stats:</strong> Shows visitor counter and application statistics</li>
                    <li><strong>Captcha:</strong> Interactive math problem verification system</li>
                    <li><strong>Number2Words:</strong> Converts numbers to English words</li>
                </ul>
            </div>

            <a href="Default.aspx" class="back-link">← Back to Home</a>
        </div>
    </form>
</body>
</html>