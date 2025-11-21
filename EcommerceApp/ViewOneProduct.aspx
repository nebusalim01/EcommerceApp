<%@ Page Title="Product Details" Language="C#" MasterPageFile="~/MainInterface.Master" AutoEventWireup="true" CodeBehind="ViewOneProduct.aspx.cs" Inherits="EcommerceApp.ViewOneProduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="card shadow-lg border-0 rounded-4">

                    <div class="row g-0">

                        <!-- Product Image -->
                        <div class="col-md-5 text-center p-4">
                            <asp:ImageButton ID="imgbtnProImg" runat="server"
                                CssClass="img-fluid rounded shadow-sm"
                                Height="350" Width="300" />
                        </div>

                        <!-- Product Details -->
                        <div class="col-md-7">
                            <div class="card-body p-4">

                                <!-- Product Name -->
                                <h3 class="card-title text-primary fw-bold mb-3">
                                    <asp:Label ID="lblProName" runat="server"></asp:Label>
                                </h3>

                                <!-- Product Description -->
                                <p class="card-text text-muted mb-3">
                                    <asp:Label ID="lblProDes" runat="server"></asp:Label>
                                </p>

                                <!-- Product Price -->
                                <h4 class="text-success fw-bold mb-4">
                                    ₹ <asp:Label ID="lblProPrice" runat="server"></asp:Label>
                                </h4>

                                <!-- Quantity Selection -->
                                <div class="mb-4">
                                    <label class="fw-bold me-2">Quantity:</label>
                                    <asp:DropDownList ID="ddQuantity" runat="server" CssClass="form-select w-auto d-inline-block"></asp:DropDownList>
                                    
                                    <asp:CustomValidator ID="CustomValidator1" runat="server"
                                        ControlToValidate="ddQuantity"
                                        ErrorMessage="Please select a quantity"
                                        ForeColor="Red" Font-Italic="true"
                                        OnServerValidate="CustomValidator1_ServerValidate">
                                    </asp:CustomValidator>
                                </div>

                                <!-- Add to Cart -->
                                <asp:Button ID="btlCart" runat="server"
                                    CssClass="btn btn-primary btn-lg rounded-pill px-4 shadow-sm mb-3"
                                    Text="Add to Cart"
                                    OnClick="btlCart_Click" />

                                <asp:Label ID="lblInsert" runat="server" Visible="False"></asp:Label>

                                <!-- Buttons Row -->
                                <div class="mt-4 d-flex gap-3">
                                    <asp:Button ID="btnContinue" runat="server" CssClass="btn btn-outline-primary" Text="Continue" OnClick="Button1_Click" />
                                    <asp:Button ID="btnViewCart" runat="server" CssClass="btn btn-outline-success" Text="View Cart" OnClick="btnViewCart_Click" />
                                </div>

                            </div>
                        </div>

                    </div> <!-- row -->
                </div>
            </div>
        </div>
    </div>
</asp:Content>
