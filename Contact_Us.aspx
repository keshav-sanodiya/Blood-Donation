<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Contact_Us.aspx.cs" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server"></asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<section class="section">
    <h2>Contact Us</h2>
    <p></p>

    <p><b>📍 Address:</b> District Hospital Bhopal. 
       <br><b>📞 Phone:</b> +91   
       <br><b>📧 Email:</b> bloodbank@gmail.com</p>

    <form>
        <input type="text" placeholder="Your Name" required /><br /><br />
        <input type="email" placeholder="Email" required /><br /><br />
        <textarea placeholder="Write your message" required></textarea><br /><br />
        <button type="submit" class="btn">Submit</button>
    </form>
</section>

</asp:Content>



