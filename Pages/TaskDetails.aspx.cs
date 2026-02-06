using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using TaskManagementSystem.Models;

namespace TaskManagementSystem
{
    public partial class TaskDetails : System.Web.UI.Page
    {
        private int TaskId
        {
            get { return ViewState["TaskId"] != null ? (int)ViewState["TaskId"] : 0; }
            set { ViewState["TaskId"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
        
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                
                if (Request.QueryString["id"] != null && int.TryParse(Request.QueryString["id"], out int taskId))
                {
                    TaskId = taskId;
                    LoadTaskDetails();
                }
                else
                {
                    Response.Redirect("Login.aspx");
                }
            }
        }

        private void LoadTaskDetails()
        {
            using (var context = new TaskManagementContext())
            {
                var task = context.Tasks
                    .Include("AssignedToUser")
                    .Include("CreatedByUser")
                    .FirstOrDefault(t => t.TaskId == TaskId);

                if (task == null)
                {
                    ShowMessage("Task not found!", "alert-danger");
                    return;
                }

                string userRole = Session["Role"]?.ToString();
                int currentUserId = Convert.ToInt32(Session["UserId"]);

                
                if (userRole == "Member" && task.AssignedTo != currentUserId)
                {
                    ShowMessage("You don't have permission to view this task!", "alert-danger");
                    return;
                }

                lblTaskId.Text = "#" + task.TaskId.ToString();
                txtTitle.Text = task.Title;
                txtDescription.Text = task.Description;
                lblAssignedTo.Text = task.AssignedToUser.FullName;
                lblCreatedDate.Text = task.CreatedDate.ToString("dd MMM yyyy");
                lblAssignedDate.Text = task.AssignedDate.ToString("dd MMM yyyy");
                lblCreatedBy.Text = task.CreatedByUser.FullName;

                // Status Badge
                lblStatus.Text = task.Status;
                lblStatus.CssClass = "status-badge status-" + task.Status.ToLower();

                // Attachment
                if (!string.IsNullOrEmpty(task.AttachmentFileName))
                {
                    pnlAttachment.Visible = true;
                    lblAttachmentName.Text = task.AttachmentFileName;
                    lnkAttachment.NavigateUrl = "~/Uploads/" + task.AttachmentFilePath;
                }

                ConfigurePermissions(task, userRole);
                lnkBack.NavigateUrl = userRole == "Admin" ? "FollowUpTasks.aspx" : "MyTasks.aspx";
            }
        }

        private void ConfigurePermissions(Models.Task task, string userRole)
        {
            if (userRole == "Admin")
            {
               
                if (task.Status == "New")
                {
                    txtTitle.Enabled = true;
                    txtDescription.Enabled = true;
                    btnSave.Visible = true;
                }
                else
                {
                    txtTitle.Enabled = false;
                    txtDescription.Enabled = false;
                }

                LoadMembers();
                ddlAssignedTo.SelectedValue = task.AssignedTo.ToString();
                lblAssignedTo.Visible = false;
                ddlAssignedTo.Visible = true;
                btnSave.Visible = true;
            }
            else if (userRole == "Member")
            {
                txtTitle.Enabled = false;
                txtDescription.Enabled = false;

                ddlStatus.SelectedValue = task.Status;
                lblStatus.Visible = false;
                ddlStatus.Visible = true;
                btnSave.Visible = true;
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

                ddlAssignedTo.DataSource = members;
                ddlAssignedTo.DataTextField = "FullName";
                ddlAssignedTo.DataValueField = "UserId";
                ddlAssignedTo.DataBind();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            using (var context = new TaskManagementContext())
            {
                var task = context.Tasks.Find(TaskId);

                if (task == null)
                {
                    ShowMessage("Task not found!", "alert-danger");
                    return;
                }

                string userRole = Session["Role"]?.ToString();

                if (userRole == "Admin")
                {
                    
                    if (task.Status == "New")
                    {
                        task.Title = txtTitle.Text.Trim();
                        task.Description = txtDescription.Text.Trim();
                    }

                    int newAssignedTo = Convert.ToInt32(ddlAssignedTo.SelectedValue);

                    // Reset Assigned Date if Assigned To changed
                    if (task.AssignedTo != newAssignedTo)
                    {
                        task.AssignedTo = newAssignedTo;
                        task.AssignedDate = DateTime.Now;
                    }
                }
                else if (userRole == "Member")
                {
                    task.Status = ddlStatus.SelectedValue;
                }

                context.SaveChanges();
                ShowMessage("✅ Task updated successfully!", "alert-success");
                LoadTaskDetails();
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            string userRole = Session["Role"]?.ToString();
            Response.Redirect(userRole == "Admin" ? "FollowUpTasks.aspx" : "MyTasks.aspx");
        }

        private void ShowMessage(string message, string cssClass)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert " + cssClass;
            lblMessage.Visible = true;
        }
    }
}