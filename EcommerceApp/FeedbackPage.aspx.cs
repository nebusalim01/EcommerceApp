using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerceApp
{
    public partial class FeedbackPage : System.Web.UI.Page
    {

        ConnectionClass obj = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string s = "insert into feedback_table values(" + Session["id"] + ",'" + txtFeedback.Text + "','NULL','" + DateTime.Now.ToShortDateString() + "','Sent')";
                int a = obj.fn_NonQuery(s);
                if (a == 1)
                {
                    lblSubmit.Visible = true;
                    lblSubmit.ForeColor = System.Drawing.Color.Green;
                    lblSubmit.Text = "Thank you for shopping with us..";
                }
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("UserProfile.aspx");
        }
    }
}