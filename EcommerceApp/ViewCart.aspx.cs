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
    public partial class ViewCart : System.Web.UI.Page
    {
        ConnectionClass obj = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                cartview();
            }
        }
        public void cartview()
        {
            string s = "select cart_table.Cart_id,cart_table.Product_id,product_table.Name,product_table.Price,cart_table.Quantity,cart_table.Subtotal from product_table JOIN cart_table ON product_table.Product_id=cart_table.Product_id where cart_table.User_id=" + Session["id"] + " and cart_table.Status=" + 1 + "";
            DataSet ds = obj.fn_Dataset(s);
            gridCart.DataSource = ds;
            gridCart.DataBind();
        }

        protected void gridCart_RowEditing(object sender, GridViewEditEventArgs e)
        {
            int i = e.NewEditIndex;
            int cid = Convert.ToInt32(gridCart.DataKeys[i].Values["Cart_id"]);
            int pid = Convert.ToInt32(gridCart.DataKeys[i].Values["Product_id"]);
            gridCart.EditIndex = e.NewEditIndex;
            cartview();
            string s = "select product_table.Stock from Product_table JOIN cart_table ON product_table.Product_id=cart_table.Product_id where cart_table.Cart_id=" + cid + " and cart_table.Product_id=" + pid + "";
            int stock = Convert.ToInt32(obj.fn_Scalar(s));
            DropDownList ddEditQnty = (DropDownList)gridCart.Rows[i].FindControl("ddEditQnty");
            for(int j = 1; j <= stock; j++)
            {
                ddEditQnty.Items.Add(new ListItem(j.ToString(), j.ToString()));
            }
            ddEditQnty.DataBind();
        }

        protected void gridCart_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gridCart.EditIndex = -1;
            cartview();
        }

        protected void gridCart_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int cid = Convert.ToInt32(gridCart.DataKeys[i].Values["Cart_id"]);
            int pid = Convert.ToInt32(gridCart.DataKeys[i].Values["Product_id"]);
            string s = "select product_table.Stock,product_table.Price from Product_table JOIN cart_table ON product_table.Product_id=cart_table.Product_id where cart_table.Cart_id=" + cid + " and cart_table.Product_id=" + pid + "";
            SqlDataReader dr = obj.fn_Reader(s);
            while (dr.Read())
            {
                Session["stock"] = Convert.ToInt32(dr["Stock"].ToString());
                Session["price"] = Convert.ToInt32(dr["Price"].ToString());
            }
            DropDownList ddEditQnty = (DropDownList)gridCart.Rows[i].FindControl("ddEditQnty");
            for (int j = 1; j <= Convert.ToInt32(Session["stock"]); j++)
            {
                ddEditQnty.Items.Add(new ListItem(j.ToString(), j.ToString()));
            }
            int quantity = Convert.ToInt32(ddEditQnty.SelectedItem.Value);
            int price = Convert.ToInt32(Session["price"]);
            int subtotal = quantity * price;
            string s1 = "update cart_table set Quantity=" + quantity + ",Subtotal=" + subtotal + " where Cart_id=" + Convert.ToInt32(cid) + "";
            obj.fn_NonQuery(s1);
            gridCart.EditIndex = -1;
            cartview();
        }

        protected void gridCart_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int i = e.RowIndex;
            int cid = Convert.ToInt32(gridCart.DataKeys[i].Values["Cart_id"]);
            string s = "delete from cart_table where Cart_id=" + cid + "";
            obj.fn_NonQuery(s);
            cartview();
        }

        protected void btncnfm_Click(object sender, EventArgs e)
        {
            string s10 = "select COUNT(Cart_id) from cart_table where User_id=" + Session["id"] + " and Status='1'";
            int cartcount = Convert.ToInt32(obj.fn_Scalar(s10));
            if (cartcount == 0)
            {
                lblconfirm.Visible = true;
                lblconfirm.ForeColor = System.Drawing.Color.Red;
                lblconfirm.Text = "Add items to the Cart";
            }
            else
            {
                string s = "select Product_id from cart_table where User_id=" + Session["id"] + " and Status=" + 1 + "";
                SqlDataReader dr = obj.fn_Reader(s);
                List<int> ProItemlst = new List<int>();
                while (dr.Read())
                {
                    ProItemlst.Add(Convert.ToInt32(dr["Product_id"].ToString()));
                }
                foreach (int i in ProItemlst)
                {
                    string s2 = "select * from cart_table where User_id=" + Session["id"] + " and Product_id=" + i + " and Status=" + 1 + "";
                    SqlDataReader dr2 = obj.fn_Reader(s2);
                    int qnty = 0, subtotal = 0;
                    while (dr2.Read())
                    {
                        qnty = Convert.ToInt32(dr2["Quantity"].ToString());
                        subtotal = Convert.ToInt32(dr2["Subtotal"].ToString());
                    }
                    string s3 = "insert into order_table values(" + Session["id"] + "," + i + "," + qnty + "," + subtotal + ",'Ordered','" + DateTime.Now.ToShortDateString() + "')";
                    int a = Convert.ToInt32(obj.fn_NonQuery(s3));
                    if (a == 1)
                    {
                        string s4 = "update cart_table set Status=" + 0 + " where User_id=" + Session["id"] + " and Product_id=" + i + "";
                        int b = Convert.ToInt32(obj.fn_NonQuery(s4));
                        if (b == 1)
                        {
                            continue;
                        }
                        else
                        {
                            lblconfirm.Visible = true;
                            lblconfirm.ForeColor = System.Drawing.Color.Red;
                            lblconfirm.Text = "Something went wrong..";
                        }
                    }
                }
                string s5 = "select SUM(Subtotal) from order_table where User_id=" + Session["id"] + " and Status='Ordered'";
                int grndtotl = Convert.ToInt32(obj.fn_Scalar(s5));
                string s6 = "insert into bill_table values(" + Session["id"] + "," + grndtotl + ",'" + DateTime.Now.ToShortDateString() + "')";
                int c = Convert.ToInt32(obj.fn_NonQuery(s6));
                if (c == 1)
                {
                    foreach (int i in ProItemlst)
                    {
                        string s7 = "update order_table set Status='Purchased' where User_id=" + Session["id"] + " and Product_id=" + i + "";
                        obj.fn_NonQuery(s7);
                    }

                }
                Response.Redirect("BillPage.aspx");
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("UserProfile.aspx");
        }
    }
}
