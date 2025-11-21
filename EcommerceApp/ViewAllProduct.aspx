<%@ Page Title="View All Products" Language="C#" MasterPageFile="~/MainInterface.Master" AutoEventWireup="true" CodeBehind="ViewAllProduct.aspx.cs" Inherits="EcommerceApp.viewAllProduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        /* Remove underline from link buttons */
        .no-underline {
            text-decoration: none !important;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container my-5">
        <h2 class="text-center text-primary mb-4">Available Products</h2>
        <div class="row g-4">

            <asp:DataList ID="dlProductView" runat="server" RepeatColumns="5" RepeatDirection="Horizontal" CellPadding="10">
                <ItemTemplate>
                    <div class="col">
                        <div class="card shadow-sm border-0 rounded-4 h-100 text-center">
                            <div class="card-body">
                                <!-- Product Image -->
                                <asp:ImageButton ID="imgbtnProImg" runat="server"
                                    CssClass="img-fluid mb-3 rounded shadow-sm"
                                    Height="150" Width="150"
                                    CommandArgument='<%# Eval("Product_id") %>'
                                    ImageUrl='<%# Eval("Image") %>'
                                    OnCommand="imgbtnProImg_Command" />

                                <!-- Product Name -->
                                <asp:LinkButton ID="lbtnProName" runat="server"
                                    CssClass="btn btn-outline-primary fw-bold d-block mb-2 no-underline"
                                    CommandArgument='<%# Eval("Product_id") %>'
                                    OnCommand="lbtnProName_Command"
                                    Text='<%# Eval("Name") %>' />

                                <!-- Product Description -->
                                <asp:LinkButton ID="lbtnProDes" runat="server"
                                    CssClass="text-muted small d-block mb-2 no-underline"
                                    CommandArgument='<%# Eval("Product_id") %>'
                                    OnCommand="lbtnProDes_Command"
                                    Text='<%# Eval("Description") %>' />

                                <!-- Product Price -->
                                <asp:Label ID="lblPrice" runat="server"
                                    CssClass="fw-bold text-success d-block"
                                    Text='<%# "₹ " + Eval("Price") %>' />
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:DataList>

        </div>
    </div>
</asp:Content>
