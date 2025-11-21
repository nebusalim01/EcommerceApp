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
    public partial class AddAccount : System.Web.UI.Page
    {
        ConnectionClass obj = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void CustomValidator1_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = (ddlBank.SelectedIndex != 0);
        }

        protected void CustomValidator2_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = (ddlAccType.SelectedIndex != 0);
        }

        protected void CustomValidator3_ServerValidate(object source, ServerValidateEventArgs args)
        {
            String s = "select COUNT(Account_no) from account_table where Account_no=" + Convert.ToInt32(txtAccNo.Text) + "";
            int a = Convert.ToInt32(obj.fn_Scalar(s));
            args.IsValid = (a == 0);
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string s = "insert into account_table values(" + Session["id"] + ",'" + ddlAccType.SelectedItem.Text + "','" + ddlBank.SelectedItem.Text + "'," + Convert.ToInt32(txtAccNo.Text) + "," + Convert.ToInt32(txtAccBal.Text) + ")";
                int a = Convert.ToInt32(obj.fn_NonQuery(s));
                if (a == 1)
                {
                    Label5.Visible = true;
                    Label5.Text = "Account added Successfully";
                    LinkButton1.Visible = true;
                }
                else
                {
                    Label5.Visible = true;
                    Label5.ForeColor = System.Drawing.Color.Red;
                    Label5.Text = "Something Went Wrong";

                }
            }
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            Response.Redirect("PaymentPage.aspx");
        }
    }
}