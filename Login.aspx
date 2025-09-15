<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .login-container { max-width: 400px; margin: 20px auto; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: bold; }
        .form-control { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
        .btn { padding: 10px 20px; margin-right: 10px; background: #FF9900; color: white; border: none; border-radius: 4px; cursor: pointer; }
        .error { color: red; font-size: 12px; }
        .message { margin-top: 15px; font-weight: bold; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="login-container">
        <h2>Login</h2>
        
        <div class="form-group">
            <asp:Label Text="Role:" runat="server" />
            <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-control">
                <asp:ListItem>--Select--</asp:ListItem>
                <asp:ListItem>Admin</asp:ListItem>
                <asp:ListItem>Donor</asp:ListItem>
                <asp:ListItem>Receiver</asp:ListItem>
            </asp:DropDownList>
            <asp:RequiredFieldValidator ID="rfvRole" runat="server" ErrorMessage="Select a role" 
                ControlToValidate="ddlRole" CssClass="error" Display="Dynamic" />
        </div>

        <div class="form-group">
            <asp:Label Text="Username:" runat="server" />
            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" />
            <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ErrorMessage="Username required" 
                ControlToValidate="txtUsername" CssClass="error" Display="Dynamic" />
        </div>

        <div class="form-group">
            <asp:Label Text="Password:" runat="server" />
            <asp:TextBox ID="txtPassword" TextMode="Password" runat="server" CssClass="form-control" />
            <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ErrorMessage="Password required" 
                ControlToValidate="txtPassword" CssClass="error" Display="Dynamic" />
        </div>

        <div class="form-group">
            <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" CssClass="btn" />
            <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" CssClass="btn" />
        </div>

        <asp:Label ID="lblMessage" runat="server" CssClass="message" />
        
    </div>
</asp:Content>



