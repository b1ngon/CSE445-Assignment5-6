<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CaptchaTryIt.aspx.cs" Inherits="WebApplication.TryIt.CaptchaTryIt" %>
<%@ Register Src="~/UserControls/CaptchaControl.ascx" TagPrefix="uc" TagName="Captcha" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Captcha User Control Test</title>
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
            border-bottom: 3px solid #0066cc;
            padding-bottom: 10px;
        }
        .info-box {
            background-color: #e8f4f8;
            padding: 20px;
            border-left: 5px solid #0066cc;
            margin: 20px 0;
            border-radius: 5px;
        }
        .test-section {
            background-color: #f9f9f9;
            padding: 25px;
            border: 2px solid #ddd;
            border-radius: 8px;
            margin: 25px 0;
        }
        .result-box {
            padding: 20px;
            margin: 20px 0;
            border-radius: 8px;
            border: 2px solid;
        }
        .success {
            background-color: #d4edda;
            border-color: #28a745;
            color: #155724;
        }
        .error {
            background-color: #f8d7da;
            border-color: #dc3545;
            color: #721c24;
        }
        .btn {
            padding: 12px 25px;
            font-size: 16px;
            cursor: pointer;
            border: none;
            border-radius: 5px;
            margin: 10px 5px;
            font-weight: 600;
        }
        .btn-primary {
            background-color: #28a745;
            color: white;
        }
        .btn-primary:hover {
            background-color: #218838;
        }
        .btn-secondary {
            background-color: #6c757d;
            color: white;
        }
        .btn-secondary:hover {
            background-color: #5a6268;
        }
        .back-link {
            display: inline-block;
            margin-top: 30px;
            color: #0066cc;
            text-decoration: none;
            font-size: 16px;
        }
        .back-link:hover {
            text-decoration: underline;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 15px 0;
        }
        th, td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: left;
        }
        th {
            background-color: #f0f0f0;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>🔧 Captcha User Control Test</h1>
            
            <!-- Component Information -->
            <div class="info-box">
                <h3>Component Information</h3>
                <table>
                    <tr>
                        <th>Property</th>
                        <th>Value</th>
                    </tr>
                    <tr>
                        <td><strong>Provider</strong></td>
                        <td>Barry</td>
                    </tr>
                    <tr>
                        <td><strong>Component Type</strong></td>
                        <td>User Control (.ascx)</td>
                    </tr>
                    <tr>
                        <td><strong>File</strong></td>
                        <td>UserControls/CaptchaControl.ascx</td>
                    </tr>
                    <tr>
                        <td><strong>Method</strong></td>
                        <td>ValidateCaptcha() → returns bool</td>
                    </tr>
                    <tr>
                        <td><strong>Description</strong></td>
                        <td>Displays a random math problem for user verification to prevent automated bot registration</td>
                    </tr>
                </table>
            </div>

            <!-- Test Section -->
            <div class="test-section">
                <h2>Interactive Captcha Test</h2>
                <p>Solve the math problem below and click "Verify Answer" to test the validation logic.</p>
                
                <!-- Include the Captcha User Control -->
                <div style="margin: 20px 0;">
                    <uc:Captcha ID="Captcha1" runat="server" />
                </div>

                <div style="margin-top: 20px;">
                    <asp:Button ID="btnValidate" runat="server" Text="✓ Verify Answer" 
                        CssClass="btn btn-primary" OnClick="btnValidate_Click" />
                    <asp:Button ID="btnReset" runat="server" Text="↻ Reset Test" 
                        CssClass="btn btn-secondary" OnClick="btnReset_Click" CausesValidation="false" />
                </div>
            </div>

            <!-- Result Display -->
            <asp:Panel ID="pnlResult" runat="server" Visible="false" CssClass="result-box">
                <h3><asp:Label ID="lblResultTitle" runat="server"></asp:Label></h3>
                <p><asp:Label ID="lblResultMessage" runat="server"></asp:Label></p>
            </asp:Panel>

            <!-- Testing Instructions -->
            <div class="info-box" style="margin-top: 30px; background-color: #fff9e6; border-left-color: #ff9900;">
                <h3>Testing Instructions for TA/Grader:</h3>
                <ol>
                    <li><strong>Correct Answer Test:</strong> Solve the math problem correctly and click "Verify Answer" - you should see a success message</li>
                    <li><strong>Incorrect Answer Test:</strong> Enter a wrong answer and click "Verify Answer" - you should see an error message and get a new question</li>
                    <li><strong>Empty Input Test:</strong> Leave the answer blank and click "Verify Answer" - you should see a validation error</li>
                    <li><strong>Refresh Test:</strong> Click the "🔄 New Question" button inside the captcha to get a different math problem</li>
                    <li><strong>Reset Test:</strong> Click "Reset Test" to clear results and get a fresh captcha</li>
                </ol>
                
                <h4>Public Methods Available in CaptchaControl:</h4>
                <ul>
                    <li><code>ValidateCaptcha()</code> - Returns true/false based on user's answer</li>
                    <li><code>ResetCaptcha()</code> - Generates a new question</li>
                    <li><code>UserAnswer</code> - Property to get the user's input text</li>
                </ul>
            </div>

            <a href="../Default.aspx" class="back-link">← Back to Home</a>
        </div>
    </form>
</body>
</html>