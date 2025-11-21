<%@ Page Title="View Feedbacks" Language="C#" MasterPageFile="~/AdminMaster.Master"
    AutoEventWireup="true" CodeBehind="ViewFeedbacks.aspx.cs"
    Inherits="EcommerceApp.ViewFeedbacks" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container my-5">
        <h2 class="text-center text-primary fw-bold mb-4">User Feedbacks</h2>

        <!-- Feedback Grid -->
        <div class="card shadow-lg border-0 rounded-4 p-4 mb-4">
            <asp:GridView ID="GrdiViewFeedback" runat="server" AutoGenerateColumns="False"
                          DataKeyNames="Feedback_id" CssClass="table table-striped table-bordered text-center"
                          OnRowCancelingEdit="GrdiViewFeedback_RowCancelingEdit"
                          OnRowEditing="GrdiViewFeedback_RowEditing"
                          OnRowUpdating="GrdiViewFeedback_RowUpdating">
                <Columns>
                    <asp:BoundField DataField="Name" HeaderText="User Name" />
                    <asp:BoundField DataField="Feedback_message" HeaderText="Feedback Message" />
                    <asp:BoundField DataField="Reply_message" HeaderText="Reply Message" />
                    <asp:CommandField HeaderText="Action" ShowEditButton="True" />
                </Columns>
            </asp:GridView>
        </div>

        <!-- Reply Panel -->
        <asp:Panel ID="Panel1" runat="server" CssClass="card shadow-lg border-0 rounded-4 p-4" Visible="False">
            <h5 class="text-primary fw-bold mb-3">Reply to Feedback</h5>
            <div class="row mb-2">
                <div class="col-md-3 fw-bold">User Name:</div>
                <div class="col-md-9"><asp:TextBox ID="txtUserName" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox></div>
            </div>
            <div class="row mb-2">
                <div class="col-md-3 fw-bold">User Email:</div>
                <div class="col-md-9"><asp:TextBox ID="txtUserEmail" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox></div>
            </div>
            <div class="row mb-2">
                <div class="col-md-3 fw-bold">Admin Name:</div>
                <div class="col-md-9"><asp:TextBox ID="txtAdminName" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox></div>
            </div>
            <div class="row mb-2">
                <div class="col-md-3 fw-bold">Admin Email:</div>
                <div class="col-md-9"><asp:TextBox ID="txtAdminEmail" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox></div>
            </div>
            <div class="row mb-2">
                <div class="col-md-3 fw-bold">Subject:</div>
                <div class="col-md-9">
                    <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtSubject" ErrorMessage="Enter Subject" ForeColor="Red"></asp:RequiredFieldValidator>
                </div>
            </div>
            <div class="row mb-3">
                <div class="col-md-3 fw-bold">Reply Message:</div>
                <div class="col-md-9">
                    <asp:TextBox ID="txtReplyMsg" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtReplyMsg" ErrorMessage="Enter Reply Message" ForeColor="Red"></asp:RequiredFieldValidator>
                </div>
            </div>
            <asp:Button ID="btnConfirm" runat="server" CssClass="btn btn-success rounded-pill px-4" OnClick="btnConfirm_Click" Text="Confirm" />
            <asp:Label ID="Label7" runat="server" CssClass="ms-3 fw-bold" Visible="False"></asp:Label>
        </asp:Panel>
    </div>
</asp:Content>
