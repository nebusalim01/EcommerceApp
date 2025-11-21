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
    public partial class AddCategory : System.Web.UI.Page
    {
        ConnectionClass obj = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string pt = "~/CategoryImages/" + fuCatPic.FileName;
                fuCatPic.SaveAs(MapPath(pt));
                string ins = "insert into category_table values('" + txtCatName.Text + "','" + txtCatDes.Text + "','" + pt + "','Active')";
                int a = obj.fn_NonQuery(ins);
                if (a == 1)
                {
                    Label4.Visible = true;
                    Label4.ForeColor = System.Drawing.Color.Green;
                    Label4.Text = "Inserted Successfully";
                }
                else
                {
                    Label4.Visible = true;
                    Label4.ForeColor = System.Drawing.Color.Red;
                    Label4.Text = "Invalid";
                }
            }
        }

        protected void cvCatImg_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (fuCatPic.HasFile)
            {
                args.IsValid = true;
            }
            else
            {
                args.IsValid = false;
            }
        }
    }
}