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
    public partial class EditProduct : System.Web.UI.Page
    {
        ConnectionClass obj = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                gridbind();
            }
        }
        public  void gridbind()
        {
            string s = "Select * from product_table";
            DataSet ds = obj.fn_Dataset(s);
            GridEditProd.DataSource = ds;
            GridEditProd.DataBind();
        }

        protected void GridEditProd_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridEditProd.EditIndex = -1;
            gridbind();
        }

        protected void GridEditProd_RowEditing(object sender, GridViewEditEventArgs e)
        {
            int i = e.NewEditIndex;
            GridEditProd.EditIndex = e.NewEditIndex;
            gridbind();

            DropDownList ddStock = (DropDownList)GridEditProd.Rows[i].FindControl("ddStock");
            for (int j = 1; j <= 100; j++)
            {
                ddStock.Items.Add(new ListItem(j.ToString(), j.ToString()));
            }
            ddStock.DataBind();
        }

        protected void GridEditProd_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int id = Convert.ToInt32(GridEditProd.DataKeys[i].Value);
            TextBox txtProName = (TextBox)GridEditProd.Rows[i].FindControl("txtProName");
            TextBox txtProDes = (TextBox)GridEditProd.Rows[i].FindControl("txtProDes");
            FileUpload fuProImg = (FileUpload)GridEditProd.Rows[i].FindControl("fuProImg");
            TextBox txtPrice = (TextBox)GridEditProd.Rows[i].FindControl("txtPrice");
            DropDownList ddStock = (DropDownList)GridEditProd.Rows[i].FindControl("ddStock");
            for(int j = 1; j <= 100; j++)
            {
                ddStock.Items.Add(new ListItem(j.ToString(), j.ToString()));
            }
            ddStock.DataBind();
            DropDownList ddStatus = (DropDownList)GridEditProd.Rows[i].FindControl("ddStatus");
            string pt = "~/ProductImages/" + fuProImg.FileName;
            fuProImg.SaveAs(MapPath(pt));
            string s = "update product_table set Name='" + txtProName.Text + "',Description='" + txtProDes.Text + "',Price='" + Convert.ToInt32(txtPrice.Text) + "',Image='" + pt + "',Stock=" + Convert.ToInt32(ddStock.SelectedItem.Text) + ",Status='" + ddStatus.SelectedItem.Text + "' where Product_id="+id+"";
            obj.fn_NonQuery(s);
            GridEditProd.EditIndex = -1;
            gridbind();
        }
    }
}