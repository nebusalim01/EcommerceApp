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
    public partial class ViewPaymentDetails : System.Web.UI.Page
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
            string s = "SELECT dbo.order_table.Order_id,dbo.user_table.Name, dbo.product_table.Name AS Product_Name, dbo.product_table.Price, dbo.order_table.Quantity, dbo.order_table.Subtotal, dbo.order_table.Status, dbo.order_table.Date FROM dbo.user_table INNER JOIN dbo.order_table ON dbo.user_table.User_id = dbo.order_table.User_id INNER JOIN dbo.product_table ON dbo.order_table.Product_id = dbo.product_table.Product_id where order_table.Status='Paid'";
            DataSet ds = obj.fn_Dataset(s);
            GridViewOrderDetails.DataSource = ds;
            GridViewOrderDetails.DataBind();
        }

        protected void GridViewOrderDetails_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridViewOrderDetails.EditIndex = e.NewEditIndex;
            gridbind();
        }

        protected void GridViewOrderDetails_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridViewOrderDetails.EditIndex = -1;
            gridbind();
        }

        protected void GridViewOrderDetails_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int id = Convert.ToInt32(GridViewOrderDetails.DataKeys[i].Value);
            DropDownList ddlStatus = (DropDownList)GridViewOrderDetails.Rows[i].FindControl("ddlStatus");
            string s = "update order_table set Status='" + ddlStatus.SelectedItem.Value + "' where Order_id=" + id + "";
            obj.fn_NonQuery(s);
            GridViewOrderDetails.EditIndex = -1;
            gridbind();
        }
    }
}