<%@ Page Title="Payment" Language="C#" MasterPageFile="~/MainInterface.Master"
    AutoEventWireup="true" CodeBehind="PaymentPage.aspx.cs"
    Inherits="EcommerceApp.PaymentPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-lg-6">

                <!-- Page Title -->
                <h2 class="text-center text-primary fw-bold mb-4">Payment</h2>

                <!-- Card -->
                <div class="card shadow-lg border-0 rounded-4">
                    <div class="card-body p-4">

                        <!-- Select Account -->
                        <div class="mb-4">
                            <label class="form-label fw-bold">Select Account:</label>
                            <asp:DropDownList ID="DropDownList1" runat="server"
                                CssClass="form-select"
                                AutoPostBack="True"
                                OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged">
                            </asp:DropDownList>

                            <asp:Label ID="Label4" runat="server"
                                CssClass="text-danger fw-semibold mt-2 d-block"
                                Visible="False"></asp:Label>
                        </div>

                        <!-- Bank Name -->
                        <div class="mb-4">
                            <label class="form-label fw-bold">Bank Name:</label>
                            <asp:Label ID="Label3" runat="server"
                                CssClass="text-primary fw-bold d-block"></asp:Label>
                        </div>

                        <!-- Pay Button -->
                        <div class="mt-4">
                            <asp:Button ID="btnPay" runat="server"
                                CssClass="btn btn-success btn-lg w-100 rounded-pill shadow-sm"
                                Text="Pay"
                                OnClick="btnPay_Click" />

                            <asp:Label ID="Label5" runat="server"
                                Visible="False"
                                CssClass="fw-bold mt-3 d-block"></asp:Label>
                        </div>

                        <!-- Add Account -->
                        <div class="text-center mt-4">
                            <asp:LinkButton ID="LinkButton1" runat="server"
                                CssClass="text-primary fw-semibold"
                                OnClick="LinkButton1_Click">
                                + Add Account
                            </asp:LinkButton>
                        </div>

                    </div>
                </div>
                <!-- End Card -->

            </div>
        </div>
    </div>

</asp:Content>
