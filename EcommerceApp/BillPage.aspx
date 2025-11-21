<%@ Page Title="Bill Details" Language="C#" MasterPageFile="~/MainInterface.Master"
    AutoEventWireup="true" CodeBehind="BillPage.aspx.cs"
    Inherits="EcommerceApp.BillPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-lg-10">

                <!-- Page Title -->
                <h2 class="text-center text-primary fw-bold mb-4">Billing Details</h2>

                <!-- Card Wrapper -->
                <div class="card shadow-lg border-0 rounded-4">
                    <div class="card-body p-4">

                        <!-- Name Section -->
                        <div class="mb-4">
                            <h5 class="fw-semibold">Customer Name:</h5>
                            <asp:Label ID="lblName" runat="server"
                                CssClass="fw-bold text-success fs-5"></asp:Label>
                        </div>

                        <!-- GridView Wrapper -->
                        <div class="table-responsive">

                            <asp:GridView ID="GridView1" runat="server"
                                CssClass="table table-striped table-bordered align-middle"
                                AutoGenerateColumns="False">

                                <HeaderStyle CssClass="table-primary text-center fw-bold" />
                                <RowStyle CssClass="align-middle" />
                                <AlternatingRowStyle CssClass="table-light" />

                                <Columns>
                                    <asp:BoundField DataField="Product_Name" HeaderText="Product Name" />
                                    <asp:BoundField DataField="Price" HeaderText="Price (₹)" />
                                    <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                                    <asp:BoundField DataField="Subtotal" HeaderText="Subtotal (₹)" />
                                    <asp:BoundField DataField="Date" HeaderText="Date" />
                                </Columns>

                            </asp:GridView>
                        </div>

                        <!-- Grand Total Row -->
                        <div class="d-flex justify-content-end mt-4">
                            <div class="p-3 bg-light rounded-3 border">
                                <h5 class="text-primary fw-bold mb-1">Grand Total</h5>
                                <asp:Label ID="lblDtotal" runat="server"
                                    CssClass="fw-bold text-success fs-4"></asp:Label>
                            </div>
                        </div>

                        <!-- Payment Button -->
                        <div class="d-flex justify-content-center mt-4">
                            <asp:Button ID="Button1" runat="server"
                                CssClass="btn btn-success btn-lg px-5 rounded-pill"
                                Text="Proceed to Payment"
                                OnClick="Button1_Click" />
                        </div>

                    </div>
                </div>

            </div>
        </div>
    </div>

</asp:Content>
