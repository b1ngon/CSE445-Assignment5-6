<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WebApplication._Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="section">
        <div>
            <h2>Application Navigation</h2>

            <asp:Button ID="btnGoLogin" runat="server" Text="Login" PostBackUrl="~/Login.aspx" />
            <asp:Button ID="btnGoSignup" runat="server" Text="Sign Up" PostBackUrl="~/Signup.aspx" />
            <asp:Button ID="btnGoMember" runat="server" Text="Member Page" PostBackUrl="~/Member.aspx" />
            <asp:Button ID="btnGoStaff" runat="server" Text="Staff Page" PostBackUrl="~/Staff.aspx" />
            <br /><br />

            <h2>Application & Components Summary</h2>

            <table border="1" cellpadding="5" cellspacing="0">
                <tr>
                    <th>Component</th>
                    <th>Type</th>
                    <th>Provider</th>
                    <th>TryIt Page</th>
                    <th>GUI Page</th>
                </tr>

                <tr>
                    <td>Encryption / Decryption / Hashing</td>
                    <td>DLL (Assignment5_Library)</td>
                    <td>Douglas Rocha</td>
                    <td><a href="TryIt/DLLLibraryTest.aspx">DLLLibraryTest.aspx</a></td>
                    <td>Used by Login / Signup</td>
                </tr>

                <tr>
                    <td>Captcha Control</td>
                    <td>User Control</td>
                    <td>Barry Ngon</td>
                    <td><a href="TryIt/CaptchaTryIt.aspx">CaptchaTryIt.aspx</a></td>
                    <td><a href="Signup.aspx">Signup.aspx</a></td>
                </tr>
                <tr>
                    <td>
                        Cookie (Data Management)
                        <br />
                        (Tested via login)
                    </td>
                    <td>
                        Cookie
                    </td>
                    <td>
                        Wiley
                    </td>
                    <td>
                        <b>Resources:</b> HttpCookie class.
                        <br />
                        <b>Used:</b> Created in WebUserControl1.ascx.cs. Read in Default.aspx.cs Page_Load to show/hide controls.
                    </td>
                    <td><a href="Login.aspx">Login.aspx</a></td>
                </tr>
                <tr>
                    <td>Member Logout & Signup</td>
                    <td>Web Forms + XML</td>
                    <td>Barry Ngon</td>
                    <td><a href="TryIt/TestLoginControl.aspx">TestLoginControl.aspx</a></td>
                    <td><a href="Login.aspx">Login.aspx</a>, <a href="Signup.aspx">Signup.aspx</a></td>
                </tr>
                <tr>
                    <td>Member Login</td>
                    <td>Web Forms + XML</td>
                    <td>Barry Ngon, Wiley Phillips and Douglas Rocha</td>
                    <td><a href="TryIt/TestLoginControl.aspx">TestLoginControl.aspx</a></td>
                    <td><a href="Login.aspx">Login.aspx</a>, <a href="Signup.aspx">Signup.aspx</a></td>
                </tr>
                <tr>
                    <td>Member Page</td>
                    <td>GUI Page</td>
                    <td>Wiley Phillips</td>
                    <td>—</td>
                    <td><a href="Member.aspx">Member.aspx</a></td>
                </tr>

                <tr>
                    <td>Staff Page (member list from Member.xml)</td>
                    <td>GUI Page + XML</td>
                    <td>Barry Ngon and Douglas Rocha</td>
                    <td>—</td>
                    <td><a href="Staff.aspx">Staff.aspx</a></td>
                </tr>

            </table>

            <h3>Try It Pages:</h3>

            <asp:Button ID="btnDllPage" runat="server" Text="DLL Page"
                OnClick="btnDllPage_Click" Width="150px" />

            <asp:Button ID="btnDougWebServicePage" runat="server" Text="Doug Web Service Test Page"
                OnClick="btnDougWebService" Width="150px" />

            <asp:Button ID="Button1" runat="server" Text="Doug Web Service Test Page"
                OnClick="btnDougWebService" Width="150px" />

            <asp:Button ID="btnBarryGlobalStats" runat="server" Text="Barry Global Stats Test"
                OnClick="btnBarryGlobalStats_Click" Width="150px" />
            
            <asp:Button ID="btnBarryCaptcha" runat="server" Text="Barry Captcha Test"
                OnClick="btnBarryCaptcha_Click" Width="150px" />
            
            <asp:Button ID="btnBarryNumber2Words" runat="server" Text="Barry Number2Words Test"
                OnClick="btnBarryNumber2Words_Click" Width="150px" />
        </div>

        <br />

        <div class="button-group">
            <h3>Page Navigation</h3>

            <asp:Button ID="btnMemberPage" runat="server" Text="Member Page"
                OnClick="btnMemberPage_Click" Width="150px" />
            <asp:Button ID="btnStaffPage" runat="server" Text="Staff Page"
                OnClick="btnStaffPage_Click" Width="150px" />
            <asp:Label ID="lblLoginStatus" runat="server" ForeColor="Green"
                Text="" Style="margin-left: 20px;"></asp:Label>
        </div>

        <br />

        <div>
            <h3>Service Directories:</h3>
            <asp:HyperLink ID="lnkDougServiceDirectory" runat="server" 
                NavigateUrl="~/DougServiceDirectory.aspx" 
                CssClass="btn btn-primary" 
                Style="display: inline-block; padding: 10px 20px; text-decoration: none; width: 200px; text-align: center;">
                Doug's Service Directory
            </asp:HyperLink>

             <asp:HyperLink ID="lnkBarryServiceDirectory" runat="server"
                NavigateUrl="~/BarryServiceDirectory.aspx"
                CssClass="btn btn-primary"
                Style="display: inline-block; padding: 10px 20px; text-decoration: none; width: 200px; text-align: center; margin-left: 10px; background-color: #28a745;">
                Barry's Service Directory
            </asp:HyperLink>

            <asp:HyperLink ID="lnkWileyServiceDirectory" runat="server"
                NavigateUrl="~/WileyServiceDirectory.aspx"
                CssClass="btn btn-primary"
                Style="display: inline-block; padding: 10px 20px; text-decoration: none; width: 200px; text-align: center; margin-left: 10px; background-color: #d9534f; color: white;">
                Wiley's Service Directory
            </asp:HyperLink>
        </div>
        


    </div>
</asp:Content>
