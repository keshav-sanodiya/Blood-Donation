using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void DetailsView1_ItemInserted(object sender, DetailsViewInsertedEventArgs e)
    {
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string patient = txtPatientName.Text;
        string bloodGroup = ddlBloodGroup.SelectedValue;
        string hospital = txtHospital.Text;

        Response.Write("<script>alert('Blood request for " + patient + " (" + bloodGroup + ") at " + hospital + " has been submitted successfully.');</script>");
    }

    protected void btnClear_Click(object sender, EventArgs e)
    {
        txtPatientName.Text = "";
        txtAge.Text = "";
        ddlGender.SelectedIndex = 0;
        ddlBloodGroup.SelectedIndex = 0;
        txtUnits.Text = "";
        txtHospital.Text = "";
        txtDoctor.Text = "";
        txtDate.Text = "";
        txtContact.Text = "";
        txtReason.Text = "";
    }
}