<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="DonateNow.aspx.cs" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
   <style>
    body {
    font-family: Arial, sans-serif;
    background: #f4f6f9;
    margin: 0;
    padding: 20px;
}
h2 {
    text-align: center;
    color: #c0392b;
    margin-bottom: 20px;
}
.form-box {
    width: 600px;
    margin: 0 auto;
    background: #fff;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0px 2px 6px rgba(0,0,0,0.1);
}
label {
    font-weight: bold;
    display: block;
    margin-top: 12px;
}
input[type=text], input[type=number], input[type=date], textarea, select {
    width: 100%;
    padding: 8px;
    margin-top: 5px;
    border-radius: 6px;
    border: 1px solid #ccc;
}
textarea {
    height: 80px;
}
.btn {
       border-style: none;
           border-color: inherit;
           border-width: medium;
           margin-top: 20px;
           padding: 10px 15px;
           border-radius: 6px;
           cursor: pointer;
           background: #c0392b;
           color: #fff;
           font-weight: bold;
           text-align: center;
       }
.btn:hover {
    background: #922b21;
}
       </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <h2>🩸 Donate Blood Form</h2>
<div class="form-box">
    <label>Full Name:</label>
    <asp:TextBox ID="txtName" runat="server"></asp:TextBox>

    <label>Age:</label>
    <asp:TextBox ID="txtAge" runat="server" TextMode="Number"></asp:TextBox>

    <label>Gender:</label>
    <asp:DropDownList ID="ddlGender" runat="server">
        <asp:ListItem>Male</asp:ListItem>
        <asp:ListItem>Female</asp:ListItem>
        <asp:ListItem>Other</asp:ListItem>
    </asp:DropDownList>

    <label>Blood Group:</label>
    <asp:DropDownList ID="ddlBloodGroup" runat="server">
        <asp:ListItem>A+</asp:ListItem>
        <asp:ListItem>A-</asp:ListItem>
        <asp:ListItem>B+</asp:ListItem>
        <asp:ListItem>B-</asp:ListItem>
        <asp:ListItem>O+</asp:ListItem>
        <asp:ListItem>O-</asp:ListItem>
        <asp:ListItem>AB+</asp:ListItem>
        <asp:ListItem>AB-</asp:ListItem>
    </asp:DropDownList>

    <label>Contact Number:</label>
    <asp:TextBox ID="txtContact" runat="server"></asp:TextBox>

    <label>Email Address:</label>
    <asp:TextBox ID="txtEmail" runat="server" TextMode="Email"></asp:TextBox>

    <label>Donation Date:</label>
    <asp:TextBox ID="txtDate" runat="server" TextMode="Date"></asp:TextBox>

    <label>Address:</label>
    <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine"></asp:TextBox>

    <asp:Button ID="btnSubmit" runat="server" Text="Submit Donation" CssClass="btn" OnClick="btnSubmit_Click" />
    &nbsp;
    <asp:Button ID="btnClear" runat="server" Text=" Clear" CssClass="btn" OnClick="btnClear_Click" />
</div>
    <br />
&nbsp;&nbsp;&nbsp;
    <br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <a href="WhyDonate.aspx" class="btn">🤔 Why Donate Blood? </a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <a href="WhoNeeds.aspx" class="btn">🩸 Who Needs Blood?</a>&nbsp;&nbsp;&nbsp; 
</asp:Content>


