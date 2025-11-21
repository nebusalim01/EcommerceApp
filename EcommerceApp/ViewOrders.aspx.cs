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
    public partial class ViewOrders : System.Web.UI.Page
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
            string s = "SELECT dbo.product_table.Name, dbo.order_table.Quantity, dbo.order_table.Subtotal, dbo.order_table.Status FROM dbo.product_table INNER JOIN dbo.order_table ON dbo.product_table.Product_id = dbo.order_table.Product_id where order_table.User_id=" + Session["id"] + "";
            DataSet ds = obj.fn_Dataset(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }
    }
}