<%@ Page Title="My Cart" Language="C#" MasterPageFile="~/MainInterface.Master"
    AutoEventWireup="true" CodeBehind="ViewCart.aspx.cs"
    Inherits="EcommerceApp.ViewCart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-lg-10">

                <!-- Page Title -->
                <h2 class="text-center text-primary fw-bold mb-4">My Cart</h2>

                <!-- Card Wrapper -->
                <div class="card shadow-lg border-0 rounded-4">
                    <div class="card-body p-4">

                        <!-- GridView Responsive Wrapper -->
                        <div class="table-responsive">

                            <asp:GridView ID="gridCart" runat="server"
                                CssClass="table table-striped table-bordered align-middle"
                                AutoGenerateColumns="False"
                                DataKeyNames="Cart_id,Product_id"
                                OnRowCancelingEdit="gridCart_RowCancelingEdit"
                                OnRowDeleting="gridCart_RowDeleting"
                                OnRowEditing="gridCart_RowEditing"
                                OnRowUpdating="gridCart_RowUpdating">

                                <HeaderStyle CssClass="table-primary text-center fw-bold" />
                                <RowStyle CssClass="align-middle" />
                                <AlternatingRowStyle CssClass="table-light" />

                                <Columns>

                                    <asp:TemplateField HeaderText="Product Name">
                                        <ItemTemplate>
                                            <asp:Label ID="lblName" runat="server"
                                                CssClass="fw-semibold"
                                                Text='<%# Eval("Name") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Price (₹)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPrice" runat="server"
                                                CssClass="text-success fw-bold"
                                                Text='<%# Eval("Price") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Quantity">
                                        <EditItemTemplate>
                                            <asp:DropDownList ID="ddEditQnty" runat="server"
                                                CssClass="form-select w-auto"></asp:DropDownList>
                                        </EditItemTemplate>

                                        <ItemTemplate>
                                            <asp:Label ID="lblQty" runat="server"
                                                Text='<%# Eval("Quantity") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Subtotal (₹)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSubtotal" runat="server"
                                                CssClass="text-primary fw-bold"
                                                Text='<%# Eval("Subtotal") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:CommandField HeaderText="Edit"
                                        ShowEditButton="True"
                                        ControlStyle-CssClass="btn btn-outline-primary btn-sm" />

                                    <asp:CommandField HeaderText="Delete"
                                        ShowDeleteButton="True"
                                        ControlStyle-CssClass="btn btn-outline-danger btn-sm" />

                                </Columns>

                            </asp:GridView>
                        </div>

                        <!-- Buttons Row -->
                        <div class="d-flex justify-content-between mt-4">

                            <asp:Button ID="btncnfm" runat="server"
                                CssClass="btn btn-primary btn-lg px-4 rounded-pill"
                                Text="Confirm"
                                OnClick="btncnfm_Click" />

                            <asp:Label ID="lblconfirm" runat="server"
                                Visible="False"
                                CssClass="text-success fw-bold ms-3"></asp:Label>

                            <asp:Button ID="Button1" runat="server"
                                CssClass="btn btn-success btn-lg px-4 rounded-pill"
                                Text="Buy Product"
                                OnClick="Button1_Click" />

                        </div>

                    </div>
                </div>

            </div>
        </div>
    </div>

</asp:Content>
