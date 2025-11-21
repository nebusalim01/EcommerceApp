<%@ Page Title="User Registration" Language="C#" MasterPageFile="~/MainInterface.Master" AutoEventWireup="true" CodeBehind="UserReg.aspx.cs" Inherits="EcommerceApp.UserReg" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-lg-6">
                <div class="card shadow-lg border-0 rounded-4">
                    <div class="card-body p-4">
                        <h3 class="text-center text-primary mb-4">User Registration</h3>

                        <!-- Name -->
                        <div class="mb-3">
                            <asp:Label ID="Label1" runat="server" CssClass="form-label fw-bold" Text="Name"></asp:Label>
                            <asp:TextBox ID="txtname" runat="server" CssClass="form-control"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                                ControlToValidate="txtname" ErrorMessage="Enter the Name"
                                CssClass="text-danger small"></asp:RequiredFieldValidator>
                        </div>

                        <!-- Address -->
                        <div class="mb-3">
                            <asp:Label ID="Label2" runat="server" CssClass="form-label fw-bold" Text="Address"></asp:Label>
                            <asp:TextBox ID="txtaddr" runat="server" TextMode="MultiLine" CssClass="form-control" Rows="3"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                                ControlToValidate="txtaddr" ErrorMessage="Enter Address"
                                CssClass="text-danger small"></asp:RequiredFieldValidator>
                        </div>

                        <!-- Phone -->
                        <div class="mb-3">
                            <asp:Label ID="Label3" runat="server" CssClass="form-label fw-bold" Text="Phone"></asp:Label>
                            <asp:TextBox ID="txtphone" runat="server" CssClass="form-control"></asp:TextBox>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
                                ControlToValidate="txtphone" ErrorMessage="Enter valid Phone Number"
                                ValidationExpression="^[6789]\d{9}$" CssClass="text-danger small"></asp:RegularExpressionValidator>
                        </div>

                        <!-- Pincode -->
                        <div class="mb-3">
                            <asp:Label ID="Label4" runat="server" CssClass="form-label fw-bold" Text="Pincode"></asp:Label>
                            <asp:TextBox ID="txtpin" runat="server" CssClass="form-control"></asp:TextBox>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server"
                                ControlToValidate="txtpin" ErrorMessage="Enter valid Pincode"
                                ValidationExpression="^[1-9]\d{5}$" CssClass="text-danger small"></asp:RegularExpressionValidator>
                        </div>

                        <!-- Email -->
                        <div class="mb-3">
                            <asp:Label ID="Label5" runat="server" CssClass="form-label fw-bold" Text="Email"></asp:Label>
                            <asp:TextBox ID="txtemail" runat="server" CssClass="form-control"></asp:TextBox>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server"
                                ControlToValidate="txtemail" ErrorMessage="Enter a valid Email"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                                CssClass="text-danger small"></asp:RegularExpressionValidator>
                            <asp:CustomValidator ID="CustomValidator1" runat="server" ControlToValidate="txtemail"
                                ErrorMessage="Email already exists" CssClass="text-danger small"
                                OnServerValidate="CustomValidator1_ServerValidate"></asp:CustomValidator>
                        </div>

                        <!-- Password -->
                        <div class="mb-3">
                            <asp:Label ID="Label6" runat="server" CssClass="form-label fw-bold" Text="Password"></asp:Label>
                            <asp:TextBox ID="txtpwd" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                                ControlToValidate="txtpwd" ErrorMessage="Enter a Password"
                                CssClass="text-danger small"></asp:RequiredFieldValidator>
                        </div>

                        <!-- Confirm Password -->
                        <div class="mb-3">
                            <asp:Label ID="Label7" runat="server" CssClass="form-label fw-bold" Text="Confirm Password"></asp:Label>
                            <asp:TextBox ID="txtconfirmpwd" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox>
                            <asp:CompareValidator ID="CompareValidator1" runat="server"
                                ControlToValidate="txtconfirmpwd" ControlToCompare="txtpwd"
                                ErrorMessage="Passwords do not match"
                                CssClass="text-danger small"></asp:CompareValidator>
                        </div>

                        <!-- Register Button -->
                        <div class="d-grid mb-3">
                            <asp:Button ID="btnreg" runat="server" Text="Register"
                                CssClass="btn btn-primary btn-lg fw-bold" OnClick="btnreg_Click" />
                        </div>

                        <!-- Success Label -->
                        <asp:Label ID="Label8" runat="server" Text="Registration Successful!"
                            CssClass="text-success fw-bold d-block text-center" Visible="False"></asp:Label>

                        <hr />

                        <!-- Links -->
                        <div class="text-center">
                            <asp:LinkButton ID="LinkButton2" runat="server" CausesValidation="False"
                                CssClass="btn btn-link text-decoration-underline" OnClick="LinkButton2_Click">
                                Already have an account? Login
                            </asp:LinkButton>
                            <br />
                            <asp:LinkButton ID="LinkButton1" runat="server" CausesValidation="False"
                                CssClass="btn btn-link text-decoration-underline" OnClick="LinkButton1_Click">
                                Register as Admin
                            </asp:LinkButton>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
