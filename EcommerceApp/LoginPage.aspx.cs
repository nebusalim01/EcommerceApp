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
    public partial class LoginPage : System.Web.UI.Page
    {
        ConnectionClass obj = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void linkbtn_userreg_Click(object sender, EventArgs e)
        {
            Response.Redirect("UserReg.aspx");
        }

        protected void linkbtn_adminreg_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminReg.aspx");
        }

        protected void btn_login_Click(object sender, EventArgs e)
        {
            string s = "select COUNT(Reg_id) from login_table where Email='" + txtemail.Text + "' and Password='" + txtpwd.Text + "'";
            int c = Convert.ToInt32(obj.fn_Scalar(s));
            if (c == 1)
            {
                string s1 = "select Reg_id from login_table where Email='" + txtemail.Text + "' and Password='" + txtpwd.Text + "'";
                int id = Convert.ToInt32(obj.fn_Scalar(s1));
                Session["id"] = id;

                string s2 = "select Login_type from login_table where Reg_id=" + Session["id"] + "";
                string type = obj.fn_Scalar(s2);
                if (type == "Admin")
                {
                    Response.Redirect("AdminProfile.aspx");
                }
                else if (type == "User")
                {
                    Response.Redirect("UserProfile.aspx");
                }
            }
            else
            {
                Label3.Visible = true;
                Label3.Text = "Invalid Email or Password";
            }
        }
    }
}
