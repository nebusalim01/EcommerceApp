<%@ Page Title="My Orders" Language="C#" MasterPageFile="~/MainInterface.Master"
    AutoEventWireup="true" CodeBehind="ViewOrders.aspx.cs"
    Inherits="EcommerceApp.ViewOrders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container my-5">
        <h2 class="text-center text-primary fw-bold mb-4">My Orders</h2>

        <!-- Orders Grid -->
        <div class="card shadow-lg border-0 rounded-4 p-4">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                          CssClass="table table-striped table-bordered text-center">
                <Columns>
                    <asp:BoundField DataField="Name" HeaderText="Product Name" />
                    <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                    <asp:BoundField DataField="Subtotal" HeaderText="Subtotal" DataFormatString="₹ {0:N2}" HtmlEncode="false"/>
                    <asp:BoundField DataField="Status" HeaderText="Status" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
