<%@ Page Title="Edit Category" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="EditCategory.aspx.cs" Inherits="EcommerceApp.EditCategory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style type="text/css">
        .card-header {
            background-color: #0d6efd; /* Bootstrap primary */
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
            background-color: #e9f2ff; /* subtle hover effect */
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
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-lg-10">
                <div class="card shadow-lg border-0 rounded-4">
                    <div class="card-header">
                        <h4 class="mb-0">Manage Categories</h4>
                    </div>
                    <div class="card-body">
                        <asp:GridView ID="CategoryGrid" runat="server" AutoGenerateColumns="False" 
                            CssClass="table table-bordered table-hover"
                            DataKeyNames="Category_id"
                            OnRowCancelingEdit="CategoryGrid_RowCancelingEdit" 
                            OnRowEditing="CategoryGrid_RowEditing" 
                            OnRowUpdating="CategoryGrid_RowUpdating">

                            <Columns>

                                <asp:TemplateField HeaderText="Category Name">
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtCatName" runat="server" CssClass="form-control"
                                                     Text='<%# Bind("Name") %>'></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvName" runat="server"
                                            ControlToValidate="txtCatName"
                                            ErrorMessage="Enter Category Name"
                                            CssClass="text-danger small"></asp:RequiredFieldValidator>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblCatName" runat="server" Text='<%# Eval("Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Description">
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtCatDes" runat="server" CssClass="form-control" 
                                                     Text='<%# Bind("Description") %>' TextMode="MultiLine"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvDesc" runat="server"
                                            ControlToValidate="txtCatDes"
                                            ErrorMessage="Enter Category Description"
                                            CssClass="text-danger small"></asp:RequiredFieldValidator>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="lblCatDes" runat="server" Text='<%# Eval("Description") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Category Image">
                                    <EditItemTemplate>
                                        <asp:FileUpload ID="fuCatPic" runat="server" CssClass="form-control" />
                                        <asp:RequiredFieldValidator ID="rfvImage" runat="server"
                                            ControlToValidate="fuCatPic"
                                            ErrorMessage="Upload Category Photo"
                                            CssClass="text-danger small"></asp:RequiredFieldValidator>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Image ID="imgCategory" runat="server" Height="80px" Width="80px"
                                                   CssClass="rounded shadow-sm"
                                                   ImageUrl='<%# Eval("Image") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Status">
                                    <EditItemTemplate>
                                        <asp:DropDownList ID="ddStatus" runat="server" CssClass="form-select"
                                                          SelectedValue='<%# Bind("Status") %>'>
                                            <asp:ListItem>Active</asp:ListItem>
                                            <asp:ListItem>Inactive</asp:ListItem>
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
