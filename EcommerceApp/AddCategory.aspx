<%@ Page Title="Add Category" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <script runat="server">
        // Connection string (update according to your setup)
        string connStr = @"Data Source=.;Initial Catalog=EcommerceDB;Integrated Security=True";

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                if (fuCatPic.HasFile)
                {
                    string folderPath = "~/CategoryImages/";
                    string filePath = folderPath + fuCatPic.FileName;
                    fuCatPic.SaveAs(Server.MapPath(filePath));

                    using (System.Data.SqlClient.SqlConnection con = new System.Data.SqlClient.SqlConnection(connStr))
                    {
                        string query = "INSERT INTO category_table (category_name, category_description, category_image, category_status) " +
                                       "VALUES (@name, @des, @img, 'Active')";

                        using (System.Data.SqlClient.SqlCommand cmd = new System.Data.SqlClient.SqlCommand(query, con))
                        {
                            cmd.Parameters.AddWithValue("@name", txtCatName.Text.Trim());
                            cmd.Parameters.AddWithValue("@des", txtCatDes.Text.Trim());
                            cmd.Parameters.AddWithValue("@img", filePath);

                            con.Open();
                            int result = cmd.ExecuteNonQuery();
                            con.Close();

                            if (result > 0)
                            {
                                Label4.Visible = true;
                                Label4.ForeColor = System.Drawing.Color.Green;
                                Label4.Text = "Inserted Successfully!";
                                txtCatName.Text = "";
                                txtCatDes.Text = "";
                            }
                            else
                            {
                                Label4.Visible = true;
                                Label4.ForeColor = System.Drawing.Color.Red;
                                Label4.Text = "Insertion Failed!";
                            }
                        }
                    }
                }
            }
        }

        protected void cvCatImg_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = fuCatPic.HasFile;
        }
    </script>

    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-md-8 col-lg-6">
                <div class="card shadow border-0 rounded-4">
                    <div class="card-body p-4">
                        <h3 class="text-center text-primary mb-4">Add Category</h3>

                        <!-- Category Name -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">Category Name</label>
                            <asp:TextBox ID="txtCatName" runat="server" CssClass="form-control" placeholder="Enter category name"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                                ControlToValidate="txtCatName" ErrorMessage="Enter Category Name"
                                CssClass="text-danger small" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <!-- Category Description -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">Category Description</label>
                            <asp:TextBox ID="txtCatDes" runat="server" CssClass="form-control" placeholder="Enter description"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                                ControlToValidate="txtCatDes" ErrorMessage="Enter Category Description"
                                CssClass="text-danger small" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <!-- Category Image -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">Category Image</label>
                            <asp:FileUpload ID="fuCatPic" runat="server" CssClass="form-control" />
                            <asp:CustomValidator ID="cvCatImg" runat="server" Display="Dynamic" 
                                ErrorMessage="Upload Category Image" ForeColor="Red" OnServerValidate="cvCatImg_ServerValidate"></asp:CustomValidator>
                        </div>

                        <!-- Submit Button -->
                        <div class="d-grid">
                            <asp:Button ID="Button1" runat="server" CssClass="btn btn-primary fw-bold" Text="Insert" OnClick="Button1_Click" />
                        </div>

                        <!-- Status Label -->
                        <div class="text-center mt-3">
                            <asp:Label ID="Label4" runat="server" CssClass="text-success fw-bold" Visible="False"></asp:Label>
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </div>

</asp:Content>

