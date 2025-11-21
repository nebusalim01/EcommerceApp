<%@ Page Title="Login" Language="C#" MasterPageFile="~/LoginMaster.Master" AutoEventWireup="true" CodeBehind="LoginPage.aspx.cs" Inherits="EcommerceApp.LoginPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-lg-5">
                <div class="card shadow-lg border-0 rounded-4">
                    <div class="card-body p-4">
                        <h3 class="text-center text-primary mb-4">Login</h3>

                        <!-- Email -->
                        <div class="mb-3">
                            <asp:Label ID="Label1" runat="server" CssClass="form-label fw-bold text-secondary" Text="Email"></asp:Label>
                            <asp:TextBox ID="txtemail" runat="server" CssClass="form-control"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                                ControlToValidate="txtemail" ErrorMessage="Enter Email"
                                CssClass="text-danger small"></asp:RequiredFieldValidator>
                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
                                ControlToValidate="txtemail" ErrorMessage="Enter a valid Email"
                                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                                CssClass="text-danger small"></asp:RegularExpressionValidator>
                        </div>

                        <!-- Password -->
                        <div class="mb-3">
                            <asp:Label ID="Label2" runat="server" CssClass="form-label fw-bold text-secondary" Text="Password"></asp:Label>
                            <asp:TextBox ID="txtpwd" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                                ControlToValidate="txtpwd" ErrorMessage="Enter Password"
                                CssClass="text-danger small"></asp:RequiredFieldValidator>
                        </div>

                        <!-- Login Button -->
                        <div class="d-grid mb-3">
                            <asp:Button ID="btn_login" runat="server" Text="Login"
                                CssClass="btn btn-primary btn-lg fw-bold"
                                OnClick="btn_login_Click" />
                        </div>

                        <!-- Error Label -->
                        <asp:Label ID="Label3" runat="server" Text="Invalid Email or Password"
                            CssClass="text-danger fw-bold d-block text-center" Visible="False"></asp:Label>

                        <hr />

                        <!-- Links -->
                        <div class="text-center">
                            <asp:LinkButton ID="linkbtn_userreg" runat="server" CausesValidation="False"
                                CssClass="btn btn-link text-decoration-underline" OnClick="linkbtn_userreg_Click">
                                Register as User
                            </asp:LinkButton>
                            <br />
                            <asp:LinkButton ID="linkbtn_adminreg" runat="server" CausesValidation="False"
                                CssClass="btn btn-link text-decoration-underline" OnClick="linkbtn_adminreg_Click">
                                Register as Admin
                            </asp:LinkButton>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
