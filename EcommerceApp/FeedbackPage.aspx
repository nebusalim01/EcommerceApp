<%@ Page Title="Feedback" Language="C#" MasterPageFile="~/MainInterface.Master"
    AutoEventWireup="true" CodeBehind="FeedbackPage.aspx.cs"
    Inherits="EcommerceApp.FeedbackPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-lg-6">

                <!-- Page Title -->
                <h2 class="text-center text-primary fw-bold mb-4">Feedback</h2>

                <!-- Card -->
                <div class="card shadow-lg border-0 rounded-4">
                    <div class="card-body p-4">

                        <!-- Feedback Textarea -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">Enter Your Feedback:</label>
                            <asp:TextBox ID="txtFeedback" runat="server" CssClass="form-control"
                                         TextMode="MultiLine" Rows="5"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                                ControlToValidate="txtFeedback"
                                ErrorMessage="Enter Your Feedback.."
                                ForeColor="Red"
                                CssClass="d-block mt-1"></asp:RequiredFieldValidator>
                        </div>

                        <!-- Submit Button -->
                        <div class="d-flex justify-content-between align-items-center mt-3">
                            <asp:Button ID="btnSubmit" runat="server"
                                        CssClass="btn btn-success btn-lg rounded-pill"
                                        Text="Submit" OnClick="btnSubmit_Click" />

                            <asp:Label ID="lblSubmit" runat="server"
                                       Visible="False"
                                       CssClass="fw-bold text-success mt-2"></asp:Label>
                        </div>

                        <!-- Continue Shopping -->
                        <div class="text-center mt-4">
                            <asp:Button ID="Button1" runat="server" CausesValidation="False"
                                        CssClass="btn btn-primary rounded-pill"
                                        Text="Continue Shopping.." OnClick="Button1_Click" />
                        </div>

                    </div>
                </div>
                <!-- End Card -->

            </div>
        </div>
    </div>

</asp:Content>
