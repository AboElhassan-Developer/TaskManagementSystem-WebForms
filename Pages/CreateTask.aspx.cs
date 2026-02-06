using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using TaskManagementSystem.Models;

namespace TaskManagementSystem
{
    public partial class CreateTask : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (Session["Role"]?.ToString() != "Admin")
            {
                Response.Redirect("MyTasks.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadMembers();
            }
        }

        private void LoadMembers()
        {
            using (var context = new TaskManagementContext())
            {
                var members = context.Users
                    .Where(u => u.Role == "Member")
                    .OrderBy(u => u.FullName)
                    .ToList();

                ddlAssignTo.Items.Clear();
                ddlAssignTo.Items.Add(new ListItem("-- Select Member --", "0"));

                foreach (var member in members)
                {
                    ddlAssignTo.Items.Add(new ListItem(member.FullName, member.UserId.ToString()));
                }
            }
        }

        protected void btnCreate_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            try
            {
                string attachmentFileName = null;
                string attachmentFilePath = null;

                if (fuAttachment.HasFile)
                {
                    string fileName = Path.GetFileName(fuAttachment.FileName);
                    string fileExtension = Path.GetExtension(fileName).ToLower();

                    string[] allowedExtensions = { ".pdf", ".doc", ".docx", ".xls", ".xlsx", ".jpg", ".jpeg", ".png", ".gif" };

                    if (!allowedExtensions.Contains(fileExtension))
                    {
                        ShowMessage("❌ Invalid file type. Allowed types: PDF, Word, Excel, Images", "alert-danger");
                        return;
                    }

                    if (fuAttachment.FileBytes.Length > 10 * 1024 * 1024)
                    {
                        ShowMessage("❌ File size exceeds 10MB limit", "alert-danger");
                        return;
                    }

                    string uniqueFileName = Guid.NewGuid().ToString() + fileExtension;
                    string uploadPath = Server.MapPath("~/Uploads/");

                    if (!Directory.Exists(uploadPath))
                    {
                        Directory.CreateDirectory(uploadPath);
                    }

                    string fullPath = Path.Combine(uploadPath, uniqueFileName);
                    fuAttachment.SaveAs(fullPath);

                    attachmentFileName = fileName;
                    attachmentFilePath = uniqueFileName;
                }

                using (var context = new TaskManagementContext())
                {
                    var task = new Models.Task
                    {
                        Title = txtTitle.Text.Trim(),
                        Description = txtDescription.Text.Trim(),
                        AssignedTo = Convert.ToInt32(ddlAssignTo.SelectedValue),
                        CreatedBy = Convert.ToInt32(Session["UserId"]),
                        CreatedDate = DateTime.Now,
                        AssignedDate = DateTime.Now,
                        Status = "New",
                        AttachmentFileName = attachmentFileName,
                        AttachmentFilePath = attachmentFilePath
                    };

                    context.Tasks.Add(task);
                    context.SaveChanges();

                    ShowMessage("✅ Task created successfully!", "alert-success");

                    ClearForm();
                }
            }
            catch (Exception ex)
            {
                ShowMessage("❌ Error creating task: " + ex.Message, "alert-danger");
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("FollowUpTasks.aspx");
        }

        private void ClearForm()
        {
            txtTitle.Text = "";
            txtDescription.Text = "";
            ddlAssignTo.SelectedIndex = 0;
        }

        private void ShowMessage(string message, string cssClass)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert " + cssClass;
            lblMessage.Visible = true;
        }
    }
}