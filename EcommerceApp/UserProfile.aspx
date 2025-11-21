<%@ Page Title="User Profile" Language="C#" MasterPageFile="~/MainInterface.Master" AutoEventWireup="true" CodeBehind="UserProfile.aspx.cs" Inherits="EcommerceApp.UserProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container my-5">
        <!-- Title inherits master page theme color -->
        <h2 class="text-center text-primary mb-4">User Profile</h2>

        <div class="row g-4">
            <asp:DataList ID="dlcat" runat="server" RepeatColumns="5" RepeatDirection="Horizontal" CellPadding="10">
                <ItemTemplate>
                    <div class="col">
                        <div class="card shadow-sm text-center border-0 rounded-4 h-100">
                            <div class="card-body">
                                <!-- Category Image -->
                                <asp:ImageButton ID="imgbtnCatImg" runat="server" 
                                    CssClass="img-fluid mb-3 rounded shadow-sm"
                                    Height="120" Width="120"
                                    CommandArgument='<%# Eval("Category_id") %>' 
                                    ImageUrl='<%# Eval("Image") %>' 
                                    OnCommand="imgbtnCatImg_Command" />

                                <!-- Category Name -->
                                <asp:LinkButton ID="lbCategoryName" runat="server" 
                                    CssClass="btn btn-outline-primary fw-bold d-block mb-2"
                                    CommandArgument='<%# Eval("Category_id") %>'
                                    OnCommand="lbCategoryName_Command" 
                                    Text='<%# Eval("Name") %>' />

                                <!-- Category Description -->
                                <asp:LinkButton ID="lbCategoryDes" runat="server" 
                                    CssClass="text-muted small text-decoration-none d-block"
                                    CommandArgument='<%# Eval("Category_id") %>'
                                    OnCommand="lbCategoryDes_Command" 
                                    Text='<%# Eval("Description") %>' />
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:DataList>
        </div>
    </div>
</asp:Content>
