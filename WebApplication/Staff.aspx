<%@ Page Title="Staff Page" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Staff.aspx.cs" Inherits="WebApplication.Staff" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Staff Page</h2>

    <asp:Label ID="lblStaffWelcome" runat="server" Text="This is the Staff area." /><br />
    <asp:Label ID="lblStaffLastLogin" runat="server" /><br /><br />

    <h3>Registered Members</h3>
    <asp:GridView ID="gvMembers" runat="server" AutoGenerateColumns="False">
        <Columns>
            <asp:BoundField DataField="Username" HeaderText="Username" />
            <asp:BoundField DataField="Email" HeaderText="Email" />
        </Columns>
    </asp:GridView>
</asp:Content>
