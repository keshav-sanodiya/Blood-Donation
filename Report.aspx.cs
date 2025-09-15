using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Report : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string donorName = txtDonorName.Text;
        string age = txtAge.Text;
        string bloodGroup = ddlBloodGroup.SelectedValue;
        string bp = txtBP.Text;
        string hemoglobin = txtHemoglobin.Text;
        string weight = txtWeight.Text;
        string hiv = ddlHIV.SelectedValue;
        string hepatitis = ddlHepatitis.SelectedValue;
        string decision = rblDecision.SelectedValue;
        string remarks = txtRemarks.Text;

        lblMessage.Text = "Report Submitted Successfully!<br/>" +
                      "Donor Name: " + donorName + "<br/>" +
                      "Age: " + age + "<br/>" +
                      "Blood Group: " + bloodGroup + "<br/>" +
                      "Blood Pressure: " + bp + "<br/>" +
                      "Hemoglobin: " + hemoglobin + "<br/>" +
                      "Weight: " + weight + " kg<br/>" +
                      "HIV Test: " + hiv + "<br/>" +
                      "Hepatitis B Test: " + hepatitis + "<br/>" +
                      "Decision: " + decision + "<br/>" +
                      "Remarks: " + remarks;

    }


    protected void btnClear_Click(object sender, EventArgs e)
    {
        txtDonorName.Text = "";
        txtAge.Text = "";
        ddlBloodGroup.SelectedIndex = 0;
        txtBP.Text = "";
        txtHemoglobin.Text = "";
        txtWeight.Text = "";
        ddlHIV.SelectedIndex = 0;
        ddlHepatitis.SelectedIndex = 0;
        rblDecision.ClearSelection();
        txtRemarks.Text = "";
        lblMessage.Text = "";

    }
}