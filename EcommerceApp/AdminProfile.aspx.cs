using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EcommerceApp
{
    public partial class AdminProfile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void imgbtnAddCat_Click(object sender, ImageClickEventArgs e)
        {
            Response.Redirect("AddCategory.aspx");
        }

        protected void linkbtnAddCat_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddCategory.aspx");
        }

        protected void imgbtnAddPrdct_Click(object sender, ImageClickEventArgs e)
        {
            Response.Redirect("AddProduct.aspx");
        }

        protected void linkbtnAddPrdct_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddProduct.aspx");
        }

        protected void imgbtnEdtCat_Click(object sender, ImageClickEventArgs e)
        {
            Response.Redirect("EditCategory.aspx");
        }

        protected void linkbtnEdtCat_Click(object sender, EventArgs e)
        {
            Response.Redirect("EditCategory.aspx");
        }

        protected void imgbtnEdtPrdct_Click(object sender, ImageClickEventArgs e)
        {
            Response.Redirect("EditProduct.aspx");
        }

        protected void linkbtnEdtPrdct_Click(object sender, EventArgs e)
        {
            Response.Redirect("EditProduct.aspx");
        }
    }
}