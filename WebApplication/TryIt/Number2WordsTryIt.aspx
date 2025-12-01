<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Number2WordsTryIt.aspx.cs" Inherits="WebApplication.TryIt.Number2WordsTryIt" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Number2Words Service Test</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            background-color: #f5f5f5;
        }
        .container {
            max-width: 900px;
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
        .input-section {
            background-color: #f9f9f9;
            padding: 25px;
            border: 2px solid #ddd;
            border-radius: 8px;
            margin: 25px 0;
        }
        .form-group {
            margin: 20px 0;
        }
        label {
            display: block;
            font-weight: bold;
            margin-bottom: 8px;
            color: #333;
        }
        .textbox {
            width: 100%;
            max-width: 400px;
            padding: 10px;
            font-size: 16px;
            border: 2px solid #ddd;
            border-radius: 5px;
        }
        .textbox:focus {
            border-color: #0066cc;
            outline: none;
        }
        .btn {
            padding: 12px 30px;
            font-size: 16px;
            cursor: pointer;
            border: none;
            border-radius: 5px;
            margin: 10px 5px;
            font-weight: 600;
        }
        .btn-primary {
            background-color: #0066cc;
            color: white;
        }
        .btn-primary:hover {
            background-color: #0052a3;
        }
        .btn-secondary {
            background-color: #6c757d;
            color: white;
        }
        .btn-secondary:hover {
            background-color: #5a6268;
        }
        .result-box {
            padding: 20px;
            margin: 25px 0;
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
        .result-label {
            font-size: 20px;
            font-weight: bold;
            margin-top: 10px;
        }
        .examples {
            background-color: #fff3cd;
            padding: 15px;
            border-left: 5px solid #ffc107;
            margin: 20px 0;
            border-radius: 5px;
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
            <h1>🔢 Number-to-Words Web Service TryIt</h1>
            
            <!-- Service Information -->
            <div class="info-box">
                <h3>Service Information</h3>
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
                        <td><strong>Service Type</strong></td>
                        <td>SOAP Web Service (.asmx)</td>
                    </tr>
                    <tr>
                        <td><strong>Method Name</strong></td>
                        <td>Number2Words</td>
                    </tr>
                    <tr>
                        <td><strong>Input Parameter</strong></td>
                        <td>number (int)</td>
                    </tr>
                    <tr>
                        <td><strong>Return Type</strong></td>
                        <td>string</td>
                    </tr>
                    <tr>
                        <td><strong>Description</strong></td>
                        <td>Converts a numeric value to its English word representation</td>
                    </tr>
                </table>
            </div>

            <!-- Input Section -->
            <div class="input-section">
                <h2>Test the Service</h2>
                <p>Enter a number to convert to words:</p>
                
                <div class="form-group">
                    <label for="txtNumber">Number (integer):</label>
                    <asp:TextBox ID="txtNumber" runat="server" CssClass="textbox" 
                        placeholder="e.g., 123, 4567, 999999"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvNumber" runat="server" 
                        ControlToValidate="txtNumber" 
                        ErrorMessage="Number is required" 
                        ForeColor="Red" 
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                    <asp:RangeValidator ID="rvNumber" runat="server" 
                        ControlToValidate="txtNumber" 
                        Type="Integer" 
                        MinimumValue="-999999999" 
                        MaximumValue="999999999" 
                        ErrorMessage="Please enter a valid integer between -999,999,999 and 999,999,999" 
                        ForeColor="Red" 
                        Display="Dynamic">
                    </asp:RangeValidator>
                </div>

                <div>
                    <asp:Button ID="btnConvert" runat="server" Text="🔄 Convert to Words" 
                        CssClass="btn btn-primary" OnClick="btnConvert_Click" />
                    <asp:Button ID="btnClear" runat="server" Text="Clear" 
                        CssClass="btn btn-secondary" OnClick="btnClear_Click" CausesValidation="false" />
                </div>
            </div>

            <!-- Result Display -->
            <asp:Panel ID="pnlResult" runat="server" Visible="false" CssClass="result-box">
                <h3>Result:</h3>
                <div class="result-label">
                    <asp:Label ID="lblResult" runat="server"></asp:Label>
                </div>
            </asp:Panel>

            <!-- Examples Section -->
            <div class="examples">
                <h3>💡 Test Examples:</h3>
                <ul>
                    <li><strong>123</strong> → "one hundred twenty-three"</li>
                    <li><strong>1000</strong> → "one thousand"</li>
                    <li><strong>4567</strong> → "four thousand five hundred sixty-seven"</li>
                    <li><strong>100000</strong> → "one hundred thousand"</li>
                    <li><strong>0</strong> → "zero"</li>
                    <li><strong>-42</strong> → "negative forty-two"</li>
                </ul>
            </div>

            <!-- Testing Instructions -->
            <div class="info-box" style="background-color: #fff9e6; border-left-color: #ff9900;">
                <h3>Testing Instructions for TA/Grader:</h3>
                <ol>
                    <li>Enter any integer in the text box (positive or negative)</li>
                    <li>Click "Convert to Words" to call the web service</li>
                    <li>The service will return the number in English word format</li>
                    <li>Try the examples above to verify different number ranges</li>
                    <li>The service handles numbers up to 999,999,999</li>
                </ol>
            </div>

            <a href="../Default.aspx" class="back-link">← Back to Home</a>
        </div>
    </form>
</body>
</html>