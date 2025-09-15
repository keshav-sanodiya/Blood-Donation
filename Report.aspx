<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Report.aspx.cs" Inherits="Report" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Blood Donation Report Form</title>
</head>
<body>
    <form id="form1" runat="server">
        <h2 style="color:red; text-align:center;">Blood Donation Report Form</h2>

        <!-- Donor Details -->
        <h3>Donor Details</h3>
        <table>
            <tr>
                <td>Donor Name:</td>
                <td><asp:TextBox ID="txtDonorName" runat="server"></asp:TextBox></td>
            </tr>
            <tr>
                <td>Age:</td>
                <td><asp:TextBox ID="txtAge" runat="server"></asp:TextBox></td>
            </tr>
            <tr>
                <td>Blood Group:</td>
                <td>
                    <asp:DropDownList ID="ddlBloodGroup" runat="server">
                        <asp:ListItem>--Select--</asp:ListItem>
                        <asp:ListItem>A+</asp:ListItem>
                        <asp:ListItem>A-</asp:ListItem>
                        <asp:ListItem>B+</asp:ListItem>
                        <asp:ListItem>B-</asp:ListItem>
                        <asp:ListItem>O+</asp:ListItem>
                        <asp:ListItem>O-</asp:ListItem>
                        <asp:ListItem>AB+</asp:ListItem>
                        <asp:ListItem>AB-</asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
        </table>

        <!-- Medical Examination -->
        <h3>Medical Examination</h3>
        <table>
            <tr>
                <td>Blood Pressure:</td>
                <td><asp:TextBox ID="txtBP" runat="server"></asp:TextBox></td>
            </tr>
            <tr>
                <td>Hemoglobin Level (g/dl):</td>
                <td><asp:TextBox ID="txtHemoglobin" runat="server"></asp:TextBox></td>
            </tr>
            <tr>
                <td>Weight (kg):</td>
                <td><asp:TextBox ID="txtWeight" runat="server"></asp:TextBox></td>
            </tr>
        </table>

        <!-- Test Results -->
        <h3>Test Results</h3>
        <table>
            <tr>
                <td>HIV Test:</td>
                <td>
                    <asp:DropDownList ID="ddlHIV" runat="server">
                        <asp:ListItem>Negative</asp:ListItem>
                        <asp:ListItem>Positive</asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td>Hepatitis B Test:</td>
                <td>
                    <asp:DropDownList ID="ddlHepatitis" runat="server">
                        <asp:ListItem>Negative</asp:ListItem>
                        <asp:ListItem>Positive</asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>
        </table>

        <!-- Doctor's Decision -->
        <h3>Doctor’s Decision</h3>
        <asp:RadioButtonList ID="rblDecision" runat="server" RepeatDirection="Horizontal">
            <asp:ListItem Text="Fit" Value="Fit"></asp:ListItem>
            <asp:ListItem Text="Not Fit" Value="Not Fit"></asp:ListItem>
        </asp:RadioButtonList>

        <!-- Remarks -->
        <h3>Remarks</h3>
        <asp:TextBox ID="txtRemarks" runat="server" TextMode="MultiLine" Rows="4" Columns="40"></asp:TextBox>
        <br /><br />

        <!-- Buttons -->
        <asp:Button ID="btnSubmit" runat="server" Text="Submit Report" OnClick="btnSubmit_Click" />
        <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" />

        <br /><br />
        <!-- Output -->
        <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
    </form>
</body>
</html>
