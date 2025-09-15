using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class _Default : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=""C:\Users\HP\Documents\My Web Sites\BloodBankWeb\App_Data\Database.mdf"";Integrated Security=True");
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        con.Open();
        SqlCommand CMD = con.CreateCommand();
        CMD.CommandType = CommandType.Text;
        CMD.CommandText = "insert into Employee values('" + txtName.Text + "','" + txtAge.Text + "','" + ddlGender.Text + "','" + ddlBloodGroup.Text + "','" + txtContact.Text + "','" + txtEmail.Text + "','"+ txtDate.Text + "','"+ txtAddress.Text + "')";
        CMD.ExecuteNonQuery();
        con.Close();

    }

    protected void btnClear_Click(object sender, EventArgs e)
    {
        txtName.Text = "";
        txtAge.Text = "";
        ddlGender.SelectedIndex = 0;
        ddlBloodGroup.SelectedIndex = 0;
        txtContact.Text = "";
        txtEmail.Text = "";
        txtDate.Text = "";
        txtAddress.Text = "";
    }
}