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
    public partial class BillPage : System.Web.UI.Page
    {
        ConnectionClass obj = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                gridbind();
                string s1 = "SELECT dbo.user_table.Name, dbo.bill_table.Grand_total FROM dbo.user_table INNER JOIN dbo.bill_table ON dbo.user_table.User_id = dbo.bill_table.User_id INNER JOIN dbo.order_table ON dbo.user_table.User_id = dbo.order_table.User_id WHERE dbo.user_table.User_id=" + Session["id"] + " and dbo.order_table.Status='Purchased'";
                SqlDataReader dr = obj.fn_Reader(s1);
                while (dr.Read())
                {
                    lblName.Text = dr["Name"].ToString();
                    lblDtotal.Text = dr["Grand_total"].ToString();
                    Session["grandtotal"] = Convert.ToInt32(dr["Grand_total"].ToString());
                }
            }
        }
        public void gridbind()
        {
            string s = "SELECT dbo.user_table.Name, dbo.product_table.Name AS Product_Name, dbo.order_table.Quantity, dbo.order_table.Subtotal, dbo.bill_table.Grand_total, dbo.product_table.Price, dbo.bill_table.Date FROM dbo.user_table INNER JOIN dbo.bill_table ON dbo.user_table.User_id = dbo.bill_table.User_id INNER JOIN dbo.order_table ON dbo.user_table.User_id = dbo.order_table.User_id INNER JOIN dbo.product_table ON dbo.order_table.Product_id = dbo.product_table.Product_id where dbo.user_table.User_id=" + Convert.ToInt32(Session["id"]) + " and dbo.order_table.Status='Purchased' and dbo.bill_table.User_id=" + Session["id"] + "";
            DataSet ds = obj.fn_Dataset(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("PaymentPage.aspx");
        }
    }
}