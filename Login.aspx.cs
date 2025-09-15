using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {

        if (ddlRole.SelectedIndex==0 && txtUsername.Text=="Admin" || txtPassword.Text=="Admin")

        {
            Response.Redirect("AdminDash.aspx");
        }
        else if (ddlRole.SelectedIndex == 1 && txtUsername.Text == "Donor" || txtPassword.Text == "123")

        {

            Response.Redirect("DonateNow.aspx");
        }
        else if (ddlRole.SelectedIndex == 2 && txtUsername.Text == "Receiver" || txtPassword.Text == "246")

        {
            Response.Redirect("Request.aspx");
        }
        else
        {
            lblMessage.ForeColor = Color.Red;
            lblMessage.Text = "Invalid credentials! Please Fill All information are correct";
        }
        txtUsername.Text = "";
        txtPassword.Text = "";
        ddlRole.SelectedIndex = 0;
    }

    protected void btnClear_Click(object sender, EventArgs e)
    {
        ddlRole.SelectedIndex = 0;
        txtUsername.Text = "";
        txtPassword.Text = "";
        lblMessage.Text = "";
        ddlRole.Focus();
    }

    protected void btnRegister_Click(object sender, EventArgs e)
    {
        Response.Redirect("Registration.aspx");
    }
}