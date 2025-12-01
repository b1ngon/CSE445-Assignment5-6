<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Signup.aspx.cs" Inherits="WebApplication.Signup" %>
<%@ Register Src="~/UserControls/CaptchaControl.ascx" TagPrefix="uc1" TagName="Captcha" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Member Signup</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Member Signup</h2>

            <asp:Label ID="lblNewUser" runat="server" Text="Username:" AssociatedControlID="txtNewUsername" />
            <asp:TextBox ID="txtNewUsername" runat="server" /><br /><br />

            <asp:Label ID="lblEmail" runat="server" Text="Email:" AssociatedControlID="txtEmail" />
            <asp:TextBox ID="txtEmail" runat="server" /><br /><br />

            <asp:Label ID="lblNewPass" runat="server" Text="Password:" AssociatedControlID="txtNewPassword" />
            <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" /><br /><br />

            <asp:Label ID="lblConfirmPass" runat="server" Text="Confirm Password:" AssociatedControlID="txtConfirmPassword" />
            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" /><br /><br />

            <!-- Captcha -->
            <uc1:Captcha ID="CaptchaControl1" runat="server" />
            <br /><br />


            <asp:Button ID="btnSignup" runat="server" Text="Sign Up" OnClick="btnSignup_Click" /><br /><br />
            <asp:Label ID="lblSignupMessage" runat="server" ForeColor="Red" />
        </div>
    </form>
</body>
</html>
