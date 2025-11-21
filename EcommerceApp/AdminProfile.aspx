<%@ Page Title="Admin Profile" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminProfile.aspx.cs" Inherits="EcommerceApp.AdminProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    </asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container my-5">
        <h2 class="text-center text-primary mb-4">Admin Profile</h2>
        <div class="row g-4">

            <!-- Add Category -->
            <div class="col-md-6 col-lg-3">
                <div class="card shadow-sm text-center border-0 rounded-4 h-100">
                    <div class="card-body">
                        <asp:ImageButton ID="imgbtnAddCat" runat="server" CssClass="img-fluid mb-3"
                            ImageUrl="~/icons/category.png" Height="100" Width="100"
                            OnClick="imgbtnAddCat_Click" />
                        <asp:LinkButton ID="linkbtnAddCat" runat="server"
                            CssClass="btn btn-outline-primary fw-bold" OnClick="linkbtnAddCat_Click">
                            Add Category
                        </asp:LinkButton>
                    </div>
                </div>
            </div>

            <!-- Add Product -->
            <div class="col-md-6 col-lg-3">
                <div class="card shadow-sm text-center border-0 rounded-4 h-100">
                    <div class="card-body">
                        <asp:ImageButton ID="imgbtnAddPrdct" runat="server" CssClass="img-fluid mb-3"
                            ImageUrl="~/icons/Product.png" Height="100" Width="100"
                            OnClick="imgbtnAddPrdct_Click" />
                        <asp:LinkButton ID="linkbtnAddPrdct" runat="server"
                            CssClass="btn btn-outline-primary fw-bold" OnClick="linkbtnAddPrdct_Click">
                            Add Product
                        </asp:LinkButton>
                    </div>
                </div>
            </div>

            <!-- Edit Category -->
            <div class="col-md-6 col-lg-3">
                <div class="card shadow-sm text-center border-0 rounded-4 h-100">
                    <div class="card-body">
                        <asp:ImageButton ID="imgbtnEdtCat" runat="server" CssClass="img-fluid mb-3"
                            ImageUrl="~/icons/CategoryEdit.png" Height="100" Width="100"
                            OnClick="imgbtnEdtCat_Click" />
                        <asp:LinkButton ID="linkbtnEdtCat" runat="server"
                            CssClass="btn btn-outline-primary fw-bold" OnClick="linkbtnEdtCat_Click">
                            Edit Category
                        </asp:LinkButton>
                    </div>
                </div>
            </div>

            <!-- Edit Product -->
            <div class="col-md-6 col-lg-3">
                <div class="card shadow-sm text-center border-0 rounded-4 h-100">
                    <div class="card-body">
                        <asp:ImageButton ID="imgbtnEdtPrdct" runat="server" CssClass="img-fluid mb-3"
                            ImageUrl="~/icons/ProductEdit.png" Height="100" Width="100"
                            OnClick="imgbtnEdtPrdct_Click" />
                        <asp:LinkButton ID="linkbtnEdtPrdct" runat="server"
                            CssClass="btn btn-outline-primary fw-bold" OnClick="linkbtnEdtPrdct_Click">
                            Edit Product
                        </asp:LinkButton>
                        <br />
                    </div>
                </div>
            </div>

        </div>
    </div>
</asp:Content>
