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
    public partial class EditCategory : System.Web.UI.Page
    {
        ConnectionClass obj = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                gridbind();
            }
        }

        public void gridbind()
        {
            string s = "select * from category_table";
            DataSet ds = obj.fn_Dataset(s);
            CategoryGrid.DataSource = ds;
            CategoryGrid.DataBind();
        }
        protected void CategoryGrid_RowEditing(object sender, GridViewEditEventArgs e)
        {
            CategoryGrid.EditIndex = e.NewEditIndex;
            gridbind(); ;
        }

        protected void CategoryGrid_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            CategoryGrid.EditIndex = -1;
            gridbind();
        }

        protected void CategoryGrid_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            if (Page.IsValid)
            {
                int i = e.RowIndex;
                int id = Convert.ToInt32(CategoryGrid.DataKeys[i].Value);
                TextBox txtCatName = (TextBox)CategoryGrid.Rows[i].FindControl("txtCatName");
                TextBox txtCatDes = (TextBox)CategoryGrid.Rows[i].FindControl("txtCatDes");
                FileUpload fuCatPic = (FileUpload)CategoryGrid.Rows[i].FindControl("fuCatPic");
                DropDownList ddStatus = (DropDownList)CategoryGrid.Rows[i].FindControl("ddStatus");
                string pt = "~/CategoryImages/" + fuCatPic.FileName;
                fuCatPic.SaveAs(MapPath(pt));
                string status = ddStatus.SelectedItem.Text;
                string s = "update category_table set Name='" + txtCatName.Text + "',Description='" + txtCatDes.Text + "',Image='" + pt + "',Status='" + status + "'  where category_id=" + id + "";
                obj.fn_NonQuery(s);
                CategoryGrid.EditIndex = -1;
                gridbind();
            }
        }
    }
}