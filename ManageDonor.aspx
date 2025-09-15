<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="ManageDonor.aspx.cs" Inherits="_Default" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 20px;
        }
        .box {
            width: 600px;
            margin: 80px auto;
            background: #fff;
            padding: 40px;
            border-radius: 12px;
            text-align: center;
            box-shadow: 0px 3px 8px rgba(0,0,0,0.15);
        }
        h2 {
            color: #c0392b;
        }
        p {
            font-size: 18px;
            margin-top: 15px;
            color: #555;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="box">
        <h2>🚧 Manage Donor Page</h2>
        <p>This module is <b>under development</b>. Please check back later.</p>
        <p>&nbsp;</p>
        <p>
            <asp:GridView ID="GridView1" runat="server" Height="232px" OnSelectedIndexChanged="GridView1_SelectedIndexChanged1" Width="587px">
            </asp:GridView>
        </p>
    </div>
</asp:Content>


