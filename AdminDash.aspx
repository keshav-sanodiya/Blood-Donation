<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AdminDash.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 0;
        }
        .sidebar {
            width: 220px;
            height: 100vh;
            background: #2c3e50;
            color: white;
            position: fixed;
            top: 0;
            left: 0;
            padding-top: 30px;
        }
        .sidebar h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        .sidebar a, .sidebar asp {
            display: block;
            padding: 12px 20px;
            margin: 8px;
            background: #34495e;
            text-decoration: none;
            color: white;
            border-radius: 6px;
            text-align: center;
        }
        .sidebar a:hover, .sidebar asp:hover {
            background: #1abc9c;
        }
        .content {
            margin-left: 240px;
            padding: 30px;
        }
        .card {
            background: white;
            padding: 20px;
            margin-bottom: 20px;
            border-radius: 10px;
            box-shadow: 0px 2px 6px rgba(0,0,0,0.1);
        }
        .logout-btn {
            background: #e74c3c !important;
        }
        .logout-btn:hover {
            background: #c0392b !important;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="sidebar">
            <h2>Admin Panel</h2>
            <p>
                <asp:Button ID="Button1" runat="server" Height="50px" OnClick="Button1_Click" Text="®️ Manage Request" Width="216px" />
            </p>
            <p style="height: 50px">
                <asp:Button ID="Button2" runat="server" Height="48px" OnClick="Button2_Click" Text="🩸Mange Donor" Width="216px" />
            </p>
            <p style="height: 50px">
                <asp:Button ID="Button3" runat="server" Height="49px" OnClick="Button3_Click" Text="📑Generate Report" Width="216px" />
            </p>
&nbsp;<asp:Button ID="btnLogout" runat="server" Text="🚪 Logout" CssClass="logout-btn" OnClick="btnLogout_Click" Height="62px" Width="218px" />
        </div>

        <div class="content">
            <h1>Welcome, Admin!</h1>
            <div class="card">
                <h3>📌 Manage Request</h3>
                <p>View and approve/reject blood requests here.</p>
            </div>
            <div class="card">
                <h3>👤 Manage Donor</h3>
                <p>View, add, or delete donors from the system.</p>
            </div>
            <div class="card">
                <h3>📊 Generate Report</h3>
                <p>Generate monthly or yearly reports for donors and requests.</p>
            </div>
        </div>
    </form>
</body>
</html>

