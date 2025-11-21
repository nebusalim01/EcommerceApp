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
    public partial class AddProduct : System.Web.UI.Page
    {
        ConnectionClass obj = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string s = "select Category_id,Name from category_table where Status='Active'";
                DataSet ds = obj.fn_Dataset(s);
                ddCatSel.DataSource = ds;
                ddCatSel.DataValueField = "Category_id";
                ddCatSel.DataTextField = "Name";
                ddCatSel.DataBind();
                for(int i = 1; i <= 100; i++)
                {
                    ddStock.Items.Add(new ListItem(i.ToString(), i.ToString()));
                }
                ddCatSel.Items.Insert(0, new ListItem("--Select--","0"));
                ddStock.Items.Insert(0, new ListItem("--Select--","0"));
            }
        }
        protected void btnInsert_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string pt = "~/ProductImages/" + fuPrdctImage.FileName;
                fuPrdctImage.SaveAs(MapPath(pt));
                string s = "insert into product_table values(" + Convert.ToInt32(ddCatSel.SelectedItem.Value) + ",'" + txtPrdctName.Text + "','" + txtPrdctDes.Text + "'," + txtPrdctPrice.Text + ",'" + pt + "'," + Convert.ToInt32(ddStock.SelectedItem.Text) + ",'Available')";
                int a = obj.fn_NonQuery(s);
                if (a == 1)
                {
                    Label6.Visible = true;
                    Label6.ForeColor = System.Drawing.Color.Green;
                    Label6.Text = "Inserted Successfully";
                }
                else
                {
                    Label6.Visible = true;
                    Label6.ForeColor = System.Drawing.Color.Red;
                    Label6.Text = "Invalid";
                }
            }
        }

        protected void cvCatName_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (ddCatSel.SelectedItem.Value == "0")
            {
                args.IsValid = false;
            }
            else
            {
                args.IsValid = true;
            }
        }

        protected void cvStockCount_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (ddStock.SelectedItem.Value == "0")
            {
                args.IsValid = false;
            }
            else
            {
                args.IsValid = true;
            }
        }

        protected void cvFileUpload_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (fuPrdctImage.HasFile)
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