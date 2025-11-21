<%@ Page Title="View Payment Details" Language="C#" MasterPageFile="~/AdminMaster.Master"
    AutoEventWireup="true" CodeBehind="ViewPaymentDetails.aspx.cs"
    Inherits="EcommerceApp.ViewPaymentDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container my-5">
        <h2 class="text-center text-primary fw-bold mb-4">Payment Details</h2>

        <div class="card shadow-lg border-0 rounded-4 p-4">
            <asp:GridView ID="GridViewOrderDetails" runat="server" AutoGenerateColumns="False" 
                          DataKeyNames="Order_id" CssClass="table table-striped table-bordered text-center"
                          OnRowCancelingEdit="GridViewOrderDetails_RowCancelingEdit" 
                          OnRowEditing="GridViewOrderDetails_RowEditing" 
                          OnRowUpdating="GridViewOrderDetails_RowUpdating">
                <Columns>
                    <asp:BoundField DataField="Name" HeaderText="User Name" />
                    <asp:BoundField DataField="Product_Name" HeaderText="Product Name" />
                    <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="₹ {0:N2}" HtmlEncode="false"/>
                    <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                    <asp:BoundField DataField="Subtotal" HeaderText="Subtotal" DataFormatString="₹ {0:N2}" HtmlEncode="false"/>
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("Status") %>'></asp:Label>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                                <asp:ListItem>Paid</asp:ListItem>
                                <asp:ListItem>Delivered</asp:ListItem>
                            </asp:DropDownList>
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="Date" HeaderText="Date" DataFormatString="{0:dd-MM-yyyy}" />
                    <asp:CommandField HeaderText="Action" ShowEditButton="True" />
                </Columns>
            </asp:GridView>
        </div>
    </div>

</asp:Content>
