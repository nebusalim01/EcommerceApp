using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Text;

namespace EcommerceApp
{
    public partial class ViewFeedbacks : System.Web.UI.Page
    {
        ConnectionClass obj = new ConnectionClass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                gridbind();
            }
        }
        public void gridbind()
        {
            string s = "SELECT dbo.feedback_table.Feedback_id,dbo.user_table.Name, dbo.feedback_table.Feedback_message, dbo.feedback_table.Reply_message, dbo.feedback_table.Date, dbo.login_table.Email FROM dbo.user_table INNER JOIN dbo.feedback_table ON dbo.user_table.User_id = dbo.feedback_table.User_id INNER JOIN dbo.login_table ON dbo.feedback_table.User_id = dbo.login_table.Reg_id where dbo.feedback_table.Feedback_status='Sent'";
            DataSet ds = obj.fn_Dataset(s);
            GrdiViewFeedback.DataSource = ds;
            GrdiViewFeedback.DataBind();
        }

        protected void GrdiViewFeedback_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GrdiViewFeedback.EditIndex = e.NewEditIndex;
            gridbind();
        }

        protected void GrdiViewFeedback_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GrdiViewFeedback.EditIndex = -1;
            gridbind();
            Panel1.Visible = false;
        }

        protected void GrdiViewFeedback_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            Panel1.Visible = true;
            int i = e.RowIndex;
            int feedid = Convert.ToInt32(GrdiViewFeedback.DataKeys[i].Value);
            Session["feedbackid"] = feedid;
            string s = "SELECT dbo.user_table.Name, dbo.login_table.Email FROM dbo.user_table INNER JOIN dbo.login_table ON dbo.user_table.User_id = dbo.login_table.Reg_id INNER JOIN dbo.feedback_table ON dbo.login_table.Reg_id = dbo.feedback_table.User_id where dbo.feedback_table.Feedback_status='Sent'";
            SqlDataReader dr = obj.fn_Reader(s);
            while (dr.Read())
            {
                txtUserName.Text = dr["Name"].ToString();
                txtUserEmail.Text = dr["Email"].ToString();
            }
            string s1 = "SELECT dbo.admin_table.Name, dbo.login_table.Email FROM dbo.login_table INNER JOIN dbo.admin_table ON dbo.login_table.Reg_id = dbo.admin_table.Admin_id where admin_table.Admin_id=" + Session["id"] + "";
            SqlDataReader dr1 = obj.fn_Reader(s1);
            while (dr1.Read())
            {
                txtAdminName.Text = dr1["Name"].ToString();
                txtAdminEmail.Text = dr1["Email"].ToString();
            }
        }

        protected void btnConfirm_Click(object sender, EventArgs e)
        {
            SendEmail2(txtAdminName.Text, txtAdminEmail.Text, "ndvv unfy josq bbas", txtUserName.Text, txtUserEmail.Text, txtSubject.Text, txtReplyMsg.Text);
            string s = "update feedback_table set Feedback_status='Replyed' where Feedback_id=" + Session["feedbackid"] + "";
            int a = Convert.ToInt32(obj.fn_NonQuery(s));
            if (a == 1)
            {
                Label7.Visible = true;
                Label7.ForeColor = System.Drawing.Color.Green;
                Label7.Text = "Successful";
                Panel1.Visible = false;
            }
            else
            {
                Label7.Visible = true;
                Label7.ForeColor = System.Drawing.Color.Red;
                Label7.Text = "Something Went Wrong..";
            }
            gridbind();
        }
        public static void SendEmail2(string yourName, string yourGmailUserName, string yourGmailPassword, string toName, string toEmail, string subject, string body)

        {
            string to = toEmail; //To address    
            string from = yourGmailUserName; //From address    
            MailMessage message = new MailMessage(from, to);

            string mailbody = body;
            message.Subject = subject;
            message.Body = mailbody;
            message.BodyEncoding = Encoding.UTF8;
            message.IsBodyHtml = true;
            SmtpClient client = new SmtpClient("smtp.gmail.com", 587); //Gmail smtp    
            System.Net.NetworkCredential basicCredential1 = new
            System.Net.NetworkCredential(yourGmailUserName, yourGmailPassword);
            client.EnableSsl = true;
            client.UseDefaultCredentials = true;
            client.Credentials = basicCredential1;
            try
            {
                client.Send(message);
            }

            catch (Exception ex)
            {
                throw ex;
            }
        }

    }
}