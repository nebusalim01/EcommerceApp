using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace EcommerceApp
{
    public partial class AdminReg : System.Web.UI.Page
    {
        ConnectionClass obj = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                int regid;
                string s = "Select MAX(Reg_id) from login_table";
                string regmax = (obj.fn_Scalar(s));
                if (regmax == "")
                {
                    regid = 1;
                }
                else
                {
                    int newregmax = Convert.ToInt32(regmax);
                    regid = newregmax + 1;
                }
                string ins1 = "insert into admin_table values(" + regid + ",'" + txtname.Text + "','" + txtaddr.Text + "'," + txtphone.Text + ")";
                int a = obj.fn_NonQuery(ins1);
                if (a == 1)
                {
                    string ins2 = "insert into login_table values(" + regid + ",'" + txtemail.Text + "','" + txtpwd.Text + "','Admin')";
                    int b = obj.fn_NonQuery(ins2);
                    if (a == 1 && b == 1)
                    {
                        Label7.Visible = true;
                        Label7.Text = "Registered Successfully";
                    }
                    else
                    {
                        Label7.Visible = true;
                        Label7.Text = "Invalid";
                    }
                }
            }
            else
            {
                Label7.Visible = true;
                Label7.Text = "Invalid";

            }
        }

        protected void linkbtn_login_Click(object sender, EventArgs e)
        {
            Response.Redirect("LoginPage.aspx");
        }

        protected void linkbtn_userreg_Click(object sender, EventArgs e)
        {
            Response.Redirect("UserReg.aspx");
        }

        protected void CustomValidator1_ServerValidate(object source, ServerValidateEventArgs args)
        {
            string s = "select COUNT(Email) from login_table where Email='" + txtemail.Text + "'";
            int c = Convert.ToInt32(obj.fn_Scalar(s));
            if (c >= 1)
            {
                args.IsValid = false;
            }
            else
            {
                args.IsValid = true;
            }
        }
    }
}