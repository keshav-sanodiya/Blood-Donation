<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server"></asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<section id="hero">
    <div class="hero-content">
        <h2>Save Lives. Be a Hero.</h2>
        <p>Donate blood and bring hope to those in need. </p>
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
    </div>
</section>

<section class="section">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        .horizontal-scroll {
            display: flex;
            flex-wrap: nowrap;
            overflow-x: auto;
            gap: 20px;
            padding-bottom: 10px;
            align-items:center;
        }
        .horizontal-scroll .card {
            min-width: 300px; /* Har card ka minimum width fix */
            flex: 0 0 auto;
        }
        .container {
    display: flex;
    justify-content: center;   /* horizontally center */
    gap: 20px;                 /* box ke beech gap */
}
    </style>

        <div class="container mt-5">
            <div class="horizontal-scroll text-center">

                <!-- Our Mission -->
                <div class="card shadow-lg p-3 bg-white rounded">
                    <h4 class="text-danger">Our Mission</h4>
                   <ul class="text-start">
                        <li>Save Lives, One Drop at a Time</li>
                        <li>Promote Voluntary Blood Donation</li>
                        <li>Build a Strong Donor Network</li>
                        <li>Ensure Safe & Reliable Blood Supply</li>
                        <li>Support Hospitals & Patients</li>
                    </ul>
                </div>

                <!-- Our Services -->
                <div class="card shadow-lg p-3 bg-white rounded">
                    <h4 class="text-danger">Our Services</h4>
                    <ul class="text-start">
                        <li>Blood collection and storage</li>
                        <li>Donor registration and management</li>
                        <li>Blood typing and cross-matching</li>
                        <li>Emergency blood supply</li>
                        <li>Community outreach programs</li>
                    </ul>
                </div>

                <!-- Why Choose Us -->
                <div class="card shadow-lg p-3 bg-white rounded">
                    <h4 class="text-danger">Why Choose Us</h4>
                    <ul class="text-start">
                        <li>24/7 emergency services</li>
                        <li>State-of-the-art facilities</li>
                        <li>Experienced medical staff</li>
                        <li>Strict safety protocols</li>
                        <li>Community-focused approach</li>
                    </ul>
                </div>

            </div>
        </div>
</section>

<section class="section">
    <h2>Our Impact</h2>
    <p> We have connected hundreds of donors and patients successfully.</p>
</section>

</asp:Content>



