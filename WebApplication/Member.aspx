<%@ Page Title="Member Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Member.aspx.cs" Inherits="WebApplication.Member" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Member Page</h2>
    
    <%-- Welcome Section --%>
    <div class="alert alert-info">
        <asp:Label ID="lblWelcome" runat="server" Font-Size="Large" Font-Bold="true" /><br />
        <asp:Label ID="lblLastLogin" runat="server" Font-Italic="true" />
    </div>

    <hr />

    <%-- Service Section: Temperature Converter --%>
    <asp:Panel ID="PanelServices" runat="server">
        <h3>Member Services: Temperature Converter</h3>
        <p>Enter an integer value below to convert.</p>
        
        <div class="row" style="margin-top:20px;">
            <%-- C to F Converter --%>
            <div class="col-md-5" style="border:1px solid #ddd; padding:15px; border-radius:5px; margin-right:10px;">
                <h4>Celsius to Fahrenheit</h4>
                <div class="form-group">
                    <asp:Label runat="server" Text="Celsius:" AssociatedControlID="LabelCF" />
                    <asp:TextBox ID="LabelCF" runat="server" CssClass="form-control" Width="100%"></asp:TextBox>
                </div>
                <br />
                <asp:Button ID="ButtonCF" runat="server" OnClick="ButtonCF_Click" Text="Convert to F" CssClass="btn btn-primary" />
                <br /><br />
                <asp:Label ID="ResultCF" runat="server" Text="Result will appear here" ForeColor="Green" Font-Bold="true"></asp:Label>
            </div>

            <%-- F to C Converter --%>
            <div class="col-md-5" style="border:1px solid #ddd; padding:15px; border-radius:5px;">
                <h4>Fahrenheit to Celsius</h4>
                <div class="form-group">
                    <asp:Label runat="server" Text="Fahrenheit:" AssociatedControlID="LabelFC" />
                    <asp:TextBox ID="LabelFC" runat="server" CssClass="form-control" Width="100%"></asp:TextBox>
                </div>
                <br />
                <asp:Button ID="ButtonFC" runat="server" OnClick="ButtonFC_Click" Text="Convert to C" CssClass="btn btn-primary" />
                <br /><br />
                <asp:Label ID="ResultFC" runat="server" Text="Result will appear here" ForeColor="Green" Font-Bold="true"></asp:Label>
            </div>
        </div>
    </asp:Panel>
</asp:Content>