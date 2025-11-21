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
    public partial class UserProfile : System.Web.UI.Page
    {
        ConnectionClass obj = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CategoryBind();
            }
        }
        public void CategoryBind()
        {
            string s = "select * from category_table where Status='Active'";
            DataSet ds = obj.fn_Dataset(s);
            dlcat .DataSource = ds;
            dlcat.DataBind();
        }

        protected void imgbtnCatImg_Command(object sender, CommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Session["Catid"] = id;
            Response.Redirect("ViewAllProduct.aspx");
        }

        protected void lbCategoryName_Command(object sender, CommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Session["Catid"] = id;
            Response.Redirect("ViewAllProduct.aspx");
        }

        protected void lbCategoryDes_Command(object sender, CommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Session["Catid"] = id;
            Response.Redirect("ViewAllProduct.aspx");
        }
    }
}