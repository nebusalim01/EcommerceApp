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
    public partial class viewAllProduct : System.Web.UI.Page
    {
        ConnectionClass obj = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ProductView();
            }
        }
        public void ProductView()
        {
            string s = "select * from product_table where Category_id=" + Session["Catid"] + " and Status='Available'";
            DataSet ds = obj.fn_Dataset(s);
            dlProductView.DataSource = ds;
            dlProductView.DataBind();
        }

        protected void imgbtnProImg_Command(object sender, CommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Session["Proid"] = id;
            Response.Redirect("ViewOneProduct.aspx");
        }

        protected void lbtnProName_Command(object sender, CommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Session["Proid"] = id;
            Response.Redirect("ViewOneProduct.aspx");
        }

        protected void lbtnProDes_Command(object sender, CommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Session["Proid"] = id;
            Response.Redirect("ViewOneProduct.aspx");
        }
    }
}