<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="WhoNeeds.aspx.cs" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
 body {
      font-family: Arial, sans-serif;
      background: #f9f9f9;
      margin: 0;
      padding: 0;
    }

    .container {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
      gap: 20px;
      max-width: 1000px;
      margin: 40px auto;
      padding: 20px;
    }

    .card {
      background: white;
      padding: 25px;
      border-radius: 12px;
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
      text-align: center;
      transition: transform 0.3s;
    }

    .card:hover {
      transform: translateY(-5px);
    }

    .card h3 {
      margin: 10px 0;
      color: #333;
    }

    .card p {
      margin: 5px 0;
      font-size: 15px;
      color: #666;
    }
        .card a {
            display: inline-block;
            margin-top: 10px;
            padding: 10px 18px;
            background: #e64a19;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-weight: bold;
        }
        .card a:hover {
      background: #c62828;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <section class="section">
   <div class="container">
    <div class="card">
      <h3>💧 Who Needs Blood?</h3>
                <ul>
                    <li>Accident and trauma victims</li>
                    <li>Cancer patients undergoing treatment</li>
                    <li>Patients with blood disorders</li>
                    <li>Surgical patients</li>
                    <li>Women with pregnancy complications</li>
                </ul>

                <div class="nav">
                    <a class="btn" href="Home.aspx">Go To Home</a>
</div>
    </div>
</div>
</section>
</asp:Content>


