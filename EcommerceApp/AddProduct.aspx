<%@ Page Title="Add Product" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AddProduct.aspx.cs" Inherits="EcommerceApp.AddProduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-md-8 col-lg-6">
                <div class="card shadow border-0 rounded-4">
                    <div class="card-body p-4">
                        <h3 class="text-center text-primary mb-4">Add Product</h3>

                        <!-- Category Selection -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">Category Name</label>
                            <asp:DropDownList ID="ddCatSel" runat="server" CssClass="form-select">
                                <asp:ListItem Text="--Select Category--" Value="0" />
                            </asp:DropDownList>
                            <asp:CustomValidator ID="cvCatName" runat="server" ControlToValidate="ddCatSel"
                                ErrorMessage="Select One Category" ForeColor="Red" Display="Dynamic"
                                OnServerValidate="cvCatName_ServerValidate"></asp:CustomValidator>
                        </div>

                        <!-- Product Name -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">Product Name</label>
                            <asp:TextBox ID="txtPrdctName" runat="server" CssClass="form-control" placeholder="Enter product name"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                                ControlToValidate="txtPrdctName" ErrorMessage="Enter Product Name" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <!-- Product Description -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">Product Description</label>
                            <asp:TextBox ID="txtPrdctDes" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Enter product description"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                                ControlToValidate="txtPrdctDes" ErrorMessage="Enter Product Description" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <!-- Product Price -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">Product Price</label>
                            <asp:TextBox ID="txtPrdctPrice" runat="server" CssClass="form-control" placeholder="Enter price"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                                ControlToValidate="txtPrdctPrice" ErrorMessage="Enter Product Price" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <!-- Product Image -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">Product Image</label>
                            <asp:FileUpload ID="fuPrdctImage" runat="server" CssClass="form-control" />
                            <asp:CustomValidator ID="cvFileUpload" runat="server" ErrorMessage="Select product Image"
                                ForeColor="Red" Display="Dynamic" OnServerValidate="cvFileUpload_ServerValidate"></asp:CustomValidator>
                        </div>

                        <!-- Product Stock -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">Product Stock</label>
                            <asp:DropDownList ID="ddStock" runat="server" CssClass="form-select">
                                <asp:ListItem Text="--Select Stock--" Value="0" />
                            </asp:DropDownList>
                            <asp:CustomValidator ID="cvStockCount" runat="server" ControlToValidate="ddStock"
                                ErrorMessage="Select Stock Count" ForeColor="Red" Display="Dynamic"
                                OnServerValidate="cvStockCount_ServerValidate"></asp:CustomValidator>
                        </div>

                        <!-- Submit Button -->
                        <div class="d-grid">
                            <asp:Button ID="btnInsert" runat="server" CssClass="btn btn-primary fw-bold" Text="Insert" OnClick="btnInsert_Click" />
                        </div>

                        <!-- Status Label -->
                        <div class="text-center mt-3">
                            <asp:Label ID="Label6" runat="server" CssClass="text-success fw-bold" Visible="False"></asp:Label>
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
