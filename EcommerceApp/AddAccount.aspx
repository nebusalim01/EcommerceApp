<%@ Page Title="Add Account" Language="C#" MasterPageFile="~/MainInterface.Master"
    AutoEventWireup="true" CodeBehind="AddAccount.aspx.cs"
    Inherits="EcommerceApp.AddAccount" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-lg-6">

                <!-- Page Title -->
                <h2 class="text-center text-primary fw-bold mb-4">Add Account</h2>

                <!-- Card -->
                <div class="card shadow-lg border-0 rounded-4">
                    <div class="card-body p-4">

                        <!-- Select Bank -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">Select Bank:</label>
                            <asp:DropDownList ID="ddlBank" runat="server" CssClass="form-select">
                                <asp:ListItem>--Select--</asp:ListItem>
                                <asp:ListItem>State Bank of India</asp:ListItem>
                                <asp:ListItem>HDFS</asp:ListItem>
                                <asp:ListItem>Kerala Gramin Bank</asp:ListItem>
                            </asp:DropDownList>
                            <asp:CustomValidator ID="CustomValidator1" runat="server"
                                ErrorMessage="Select Bank"
                                ForeColor="Red"
                                OnServerValidate="CustomValidator1_ServerValidate"
                                CssClass="d-block mt-1"></asp:CustomValidator>
                        </div>

                        <!-- Account Type -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">Select Account Type:</label>
                            <asp:DropDownList ID="ddlAccType" runat="server" CssClass="form-select">
                                <asp:ListItem>--Select--</asp:ListItem>
                                <asp:ListItem>Savings Account</asp:ListItem>
                                <asp:ListItem>Current Account</asp:ListItem>
                            </asp:DropDownList>
                            <asp:CustomValidator ID="CustomValidator2" runat="server"
                                ErrorMessage="Select Account Type"
                                ForeColor="Red"
                                OnServerValidate="CustomValidator2_ServerValidate"
                                CssClass="d-block mt-1"></asp:CustomValidator>
                        </div>

                        <!-- Account Number -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">Account Number:</label>
                            <asp:TextBox ID="txtAccNo" runat="server" CssClass="form-control"></asp:TextBox>
                            <asp:CustomValidator ID="CustomValidator3" runat="server"
                                ErrorMessage="Account Already Exists"
                                ForeColor="Red"
                                OnServerValidate="CustomValidator3_ServerValidate"
                                CssClass="d-block mt-1"></asp:CustomValidator>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
                                ControlToValidate="txtAccNo"
                                ErrorMessage="Enter a Valid Account Number"
                                ValidationExpression="^[0-9]+$"
                                ForeColor="Red"
                                CssClass="d-block mt-1"></asp:RegularExpressionValidator>
                        </div>

                        <!-- Balance -->
                        <div class="mb-4">
                            <label class="form-label fw-bold">Balance Amount:</label>
                            <asp:TextBox ID="txtAccBal" runat="server" CssClass="form-control"></asp:TextBox>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server"
                                ControlToValidate="txtAccBal"
                                ErrorMessage="Enter Valid Balance Amount"
                                ValidationExpression="^[0-9]+$"
                                ForeColor="Red"
                                CssClass="d-block mt-1"></asp:RegularExpressionValidator>
                        </div>

                        <!-- Add Account Button -->
                        <div class="d-grid mb-3">
                            <asp:Button ID="Button1" runat="server" Text="Add Account"
                                CssClass="btn btn-success btn-lg rounded-pill"
                                OnClick="Button1_Click" />
                        </div>

                        <!-- Success/Failure Message -->
                        <asp:Label ID="Label5" runat="server" Visible="False" CssClass="fw-bold d-block text-success mb-3"></asp:Label>

                        <!-- Navigate to Payment Page -->
                        <div class="text-center">
                            <asp:LinkButton ID="LinkButton1" runat="server" OnClick="LinkButton1_Click"
                                CssClass="fw-bold text-primary" Visible="False">
                                Go to Payment Page
                            </asp:LinkButton>
                        </div>

                    </div>
                </div>
                <!-- End Card -->

            </div>
        </div>
    </div>
</asp:Content>
