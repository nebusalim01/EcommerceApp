<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="EditProduct.aspx.cs" Inherits="EcommerceApp.EditProduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style type="text/css">
        .card-header {
            background-color: #0d6efd;
            color: white;
            text-align: center;
            font-weight: bold;
            border-top-left-radius: 0.75rem;
            border-top-right-radius: 0.75rem;
        }

        .card {
            border-radius: 0.75rem;
            box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.15);
            border: none;
        }

        .table-hover tbody tr:hover {
            background-color: #e9f2ff;
        }

        .form-control, .form-select {
            border-radius: 0.5rem;
        }

        .text-danger {
            font-size: 0.875rem;
        }

        .btn-primary {
            background-color: #0d6efd;
            border-color: #0d6efd;
        }

        .rounded {
            border-radius: 0.5rem !important;
        }

        .img-thumb {
            height: 80px;
            width: 80px;
            border-radius: 0.5rem;
            box-shadow: 0 0.2rem 0.5rem rgba(0,0,0,0.1);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-lg-10">
                <div class="card shadow-lg border-0 rounded-4">
                    <div class="card-header">
                        <h4 class="mb-0">Manage Products</h4>
                    </div>
                    <div class="card-body">
                        <asp:GridView ID="GridEditProd" runat="server" AutoGenerateColumns="False"
                            CssClass="table table-bordered table-hover"
                            DataKeyNames="Product_id"
                            OnRowCancelingEdit="GridEditProd_RowCancelingEdit"
                            OnRowEditing="GridEditProd_RowEditing"
                            OnRowUpdating="GridEditProd_RowUpdating">

                            <Columns>

                                <asp:TemplateField HeaderText="Product Name">
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtProName" runat="server" CssClass="form-control"
                                                     Text='<%# Bind("Name") %>'></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvName" runat="server"
                                            ControlToValidate="txtProName"
                                            ErrorMessage="Enter Product Name"
                                            CssClass="text-danger"></asp:RequiredFieldValidator>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblProName" runat="server" Text='<%# Eval("Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Description">
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtProDes" runat="server" CssClass="form-control"
                                                     Text='<%# Bind("Description") %>' TextMode="MultiLine"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvDesc" runat="server"
                                            ControlToValidate="txtProDes"
                                            ErrorMessage="Enter Product Description"
                                            CssClass="text-danger"></asp:RequiredFieldValidator>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblProDes" runat="server" Text='<%# Eval("Description") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Image">
                                    <EditItemTemplate>
                                        <asp:FileUpload ID="fuProImg" runat="server" CssClass="form-control" />
                                        <asp:RequiredFieldValidator ID="rfvImage" runat="server"
                                            ControlToValidate="fuProImg"
                                            ErrorMessage="Upload Product Image"
                                            CssClass="text-danger"></asp:RequiredFieldValidator>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Image ID="imgPro" runat="server" CssClass="img-thumb"
                                                   ImageUrl='<%# Eval("Image") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Price">
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control"
                                                     Text='<%# Bind("Price") %>'></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvPrice" runat="server"
                                            ControlToValidate="txtPrice"
                                            ErrorMessage="Enter Price"
                                            CssClass="text-danger"></asp:RequiredFieldValidator>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("Price") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Stock">
                                    <EditItemTemplate>
                                        <asp:DropDownList ID="ddStock" runat="server" CssClass="form-select"></asp:DropDownList>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblStock" runat="server" Text='<%# Eval("Stock") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Status">
                                    <EditItemTemplate>
                                        <asp:DropDownList ID="ddStatus" runat="server" CssClass="form-select"
                                                          SelectedValue='<%# Bind("Status") %>'>
                                            <asp:ListItem>Available</asp:ListItem>
                                            <asp:ListItem>Unavailable</asp:ListItem>
                                        </asp:DropDownList>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblStatus" runat="server" Text='<%# Eval("Status") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:CommandField HeaderText="Action" ShowEditButton="True" />

                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
