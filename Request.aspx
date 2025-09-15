<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Request.aspx.cs" Inherits="_Default" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server"><style type="text/css">
   <style>
    body {
        font-family: Arial, sans-serif;
        background: #f9f9f9;
        padding: 20px;
    }
    h2 {
        text-align: center;
        color: #b71c1c;
        margin-bottom: 20px;
    }
    .form-box {
        width: 600px;
        margin: auto;
        background: #fff;
        padding: 25px;
        border-radius: 10px;
        box-shadow: 0px 2px 8px rgba(0,0,0,0.1);
    }
    label {
        display: block;
        margin-top: 12px;
        font-weight: bold;
    }
    input[type=text], input[type=number], input[type=date], select, textarea {
        width: 100%;
        padding: 8px;
        margin-top: 5px;
        border-radius: 6px;
        border: 1px solid #ccc;
    }
    textarea {
        height: 70px;
    }
    .btn {
        margin-top: 20px;
        padding: 10px 15px;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        background: #b71c1c;
        color: #fff;
        font-weight: bold;
    }
    .btn:hover {
        background: #7f0000;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <section class="section">
    

        <h2>🆘 Blood Request Form</h2>
        <p>यदि आपको या आपके किसी परिजन को रक्त की आवश्यकता है तो नीचे फ़ॉर्म भरें।</p>
        <div class="form-box">

            <label>Patient Name:</label>
            <asp:TextBox ID="txtPatientName" runat="server"></asp:TextBox>

            <label>Patient Age:</label>
            <asp:TextBox ID="txtAge" runat="server" TextMode="Number"></asp:TextBox>

            <label>Gender:</label>
            <asp:DropDownList ID="ddlGender" runat="server">
                <asp:ListItem>Male</asp:ListItem>
                <asp:ListItem>Female</asp:ListItem>
                <asp:ListItem>Other</asp:ListItem>
            </asp:DropDownList>

            <label>Required Blood Group:</label>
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

            <label>Units of Blood Required:</label>
            <asp:TextBox ID="txtUnits" runat="server" TextMode="Number"></asp:TextBox>

            <label>Hospital Name:</label>
            <asp:TextBox ID="txtHospital" runat="server"></asp:TextBox>

            <label>Doctor's Name:</label>
            <asp:TextBox ID="txtDoctor" runat="server"></asp:TextBox>

            <label>Required Date:</label>
            <asp:TextBox ID="txtDate" runat="server" TextMode="Date"></asp:TextBox>

            <label>Contact Number:</label>
            <asp:TextBox ID="txtContact" runat="server"></asp:TextBox>

            <label>Request Reason:</label>
            <asp:TextBox ID="txtReason" runat="server" TextMode="MultiLine"></asp:TextBox>

            <asp:Button ID="btnSubmit" runat="server" Text="Submit Request" CssClass="btn" OnClick="btnSubmit_Click" />

            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;

            <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn" OnClick="btnClear_Click" />
        </div>
            <br />
&nbsp;&nbsp;&nbsp;&nbsp;
        <a href="WhyDonate.aspx" class="btn">🤔 Why Donate Blood? </a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <a href="WhoNeeds.aspx" class="btn">🩸 Who Needs Blood?</a>&nbsp;&nbsp;&nbsp;
</section>
</asp:Content>



