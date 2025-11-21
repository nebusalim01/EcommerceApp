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
    public partial class PaymentPage : System.Web.UI.Page
    {
        ServiceReference1.ServiceClient serveobj = new ServiceReference1.ServiceClient();
        ConnectionClass obj = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string s = "Select Account_no from account_table where User_id=" + Session["id"] + "";
                DataSet ds = obj.fn_Dataset(s);
                DropDownList1.DataSource = ds;
                DropDownList1.DataTextField = "Account_no";
                DropDownList1.DataValueField = "Account_no";
                DropDownList1.DataBind();
                DropDownList1.Items.Insert(0, "--Select--");
                if (DropDownList1.Items.Count == 1)
                {
                    Response.Write("Please Add Account");
                    Label4.Visible = true;
                    Label4.Text = "Please Add Account";
                }
            }
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddAccount.aspx");
        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {
            string s = "select Bank_name from account_table where Account_no=" + Convert.ToInt32(DropDownList1.SelectedItem.Text) + "";
            string bname = obj.fn_Scalar(s);
            Label3.Text = bname.ToString();
        }

        protected void btnPay_Click(object sender, EventArgs e)
        {
            int bal = Convert.ToInt32(serveobj.AccBalance(Convert.ToInt32(DropDownList1.SelectedItem.Value)));
            int gtotal = Convert.ToInt32(Session["grandtotal"]);
            if (bal >= gtotal)
            {
                int newbal = bal - gtotal;
                int a= serveobj.BalanceUpdate(newbal, Convert.ToInt32(DropDownList1.SelectedItem.Value), Convert.ToInt32(Session["id"]));
                if (a == 1)
                {
                    Label5.Visible = true;
                    Label5.ForeColor = System.Drawing.Color.Green;
                    Label5.Text = "Payment Successful";
                    string s = "select Product_id from order_table where User_id=" + Session["id"] + " and Status='Purchased'";
                    SqlDataReader dr = obj.fn_Reader(s);
                    List<int> ProItemlst = new List<int>();
                    while (dr.Read())
                    {
                        ProItemlst.Add(Convert.ToInt32(dr["Product_id"].ToString()));
                    }
                    foreach (int i in ProItemlst)
                    {
                        string s1 = "update order_table set Status='Paid' where User_id=" + Session["id"] + " and Product_id=" + i + " and Status='Purchased'";
                        int b = Convert.ToInt32(obj.fn_NonQuery(s1));
                        if (b == 1)
                        {
                            string s2 = "select Stock from product_table where Product_id=" + i + "";
                            int totalstock = Convert.ToInt32(obj.fn_Scalar(s2));
                            string s3 = "select Quantity from order_table where User_id=" + Session["id"] + " and Product_id=" + i + "";
                            int qnty = Convert.ToInt32(obj.fn_Scalar(s3).ToString());
                            int newstock = totalstock - Convert.ToInt32(qnty);
                            string s4 = "update product_table set Stock=" + newstock + " where Product_id=" + i + "";
                            obj.fn_NonQuery(s4);
                        }
                    }
                    Response.Redirect("FeedbackPage.aspx");
                }
                else
                {
                    Label5.Visible = true;
                    Label5.ForeColor = System.Drawing.Color.Red;
                    Label5.Text = "Something went Wrong";
                }
            }
            else
            {
                Label5.Visible = true;
                Label5.ForeColor = System.Drawing.Color.Red;
                Label5.Text = "Insufficient Balance";
            }  
        }
    }
}