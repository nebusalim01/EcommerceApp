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
    public partial class ViewOneProduct : System.Web.UI.Page
    {
        ConnectionClass obj = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string s = "select * from product_table where Product_id=" + Session["Proid"] + " and Status='Available'";
                SqlDataReader dr = obj.fn_Reader(s);
                while (dr.Read())
                {
                    Session["Proprice"] = Convert.ToInt32(dr["Price"].ToString());
                    imgbtnProImg.ImageUrl = dr["Image"].ToString();
                    lblProName.Text = dr["Name"].ToString();
                    lblProDes.Text = dr["Description"].ToString();
                    lblProPrice.Text = dr["Price"].ToString();
                    int ProStock = Convert.ToInt32(dr["Stock"].ToString());
                    for (int i = 1; i <= ProStock; i++)
                    {
                        ddQuantity.Items.Add(new ListItem(i.ToString(), i.ToString()));
                    }
                    ddQuantity.DataBind();
                    ddQuantity.Items.Insert(0, "--Select--");  
                }
            }
        }

        protected void CustomValidator1_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (ddQuantity.SelectedIndex == 0)
            {
                args.IsValid = false;
            }
            else
            {
                args.IsValid = true;
            }
        }

        protected void btlCart_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string ck = "select COUNT(Cart_id) from cart_table where User_id=" + Session["id"] + " and Product_id=" + Session["Proid"] + " and Status=" + 1 + "";
                int c = Convert.ToInt32(obj.fn_Scalar(ck));
                if (c >= 1)
                {
                    lblInsert.Visible = true;
                    lblInsert.ForeColor = System.Drawing.Color.Red;
                    lblInsert.Text = "Already added to Cart";
                }
                else
                {
                    int proqty = Convert.ToInt32(ddQuantity.SelectedItem.Value);
                    int price = Convert.ToInt32(Session["Proprice"]);
                    int subtotal = proqty * price;
                    string s = "insert into cart_table values(" + Convert.ToInt32(Session["id"]) + "," + Convert.ToInt32(Session["Proid"]) + "," + proqty + "," + subtotal + "," + 1 + ")";
                    int a = obj.fn_NonQuery(s);
                    if (a == 1)
                    {
                        lblInsert.Visible = true;
                        lblInsert.ForeColor = System.Drawing.Color.Green;
                        lblInsert.Text = "Inserted";
                    }
                }
            }
        }
        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("UserProfile.aspx");
        }

        protected void btnViewCart_Click(object sender, EventArgs e)
        {
            Response.Redirect("ViewCart.aspx");
        }
    }
}