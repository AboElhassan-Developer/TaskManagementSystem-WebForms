<%@ Page Title="Create Task" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CreateTask.aspx.cs" Inherits="TaskManagementSystem.CreateTask" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .page-title {
            font-size: 28px;
            color: #333;
            font-weight: 600;
            margin: 0;
        }

        .back-link {
            color: #667eea;
            text-decoration: none;
            font-weight: 500;
        }

        .back-link:hover {
            text-decoration: underline;
        }

        .form-card {
            background: white;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            max-width: 800px;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-label {
            display: block;
            font-weight: 600;
            color: #333;
            margin-bottom: 8px;
        }

        .required {
            color: #f56565;
        }

        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 5px;
            font-size: 14px;
            font-family: inherit;
        }

        .form-control:focus {
            outline: none;
            border-color: #667eea;
        }

        textarea.form-control {
            min-height: 120px;
            resize: vertical;
        }

        .file-upload-wrapper {
            position: relative;
            overflow: hidden;
            display: inline-block;
            width: 100%;
        }

        .file-upload-input {
            font-size: 14px;
            padding: 12px 15px;
            border: 2px dashed #e0e0e0;
            border-radius: 5px;
            cursor: pointer;
            width: 100%;
        }

        .file-upload-input:hover {
            border-color: #667eea;
            background: #f8f9fa;
        }

        .file-info {
            margin-top: 10px;
            padding: 10px;
            background: #f8f9fa;
            border-radius: 5px;
            font-size: 13px;
            color: #666;
        }

        .form-actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }

        .btn {
            padding: 12px 30px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s;
        }

        .btn-success {
            background: #48bb78;
            color: white;
        }

        .btn-success:hover {
            background: #38a169;
        }

        .btn-secondary {
            background: #718096;
            color: white;
        }

        .btn-secondary:hover {
            background: #4a5568;
        }

        .alert {
            padding: 15px 20px;
            border-radius: 5px;
            margin-bottom: 20px;
        }

        .alert-success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .alert-danger {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        .validation-error {
            color: #f56565;
            font-size: 13px;
            margin-top: 5px;
        }

        .info-box {
            background: #e6f7ff;
            border-left: 4px solid #1890ff;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
        }

        .info-box p {
            margin: 5px 0;
            font-size: 14px;
            color: #0050b3;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
      <!-- Navigation Tabs للـ Admin -->
    <div style="background: white; padding: 0; margin: 10px -20px 30px -20px; box-shadow: 0 2px 5px rgba(0,0,0,0.05);">
        <div style="max-width: 1200px; margin: 0 auto; padding: 0 20px; display: flex; gap: 30px;">
            <a href="CreateTask.aspx" style="color: #667eea; text-decoration: none; padding: 15px 0; border-bottom: 3px solid #667eea; font-weight: 600;">
                ➕ Create Task
            </a>
            <a href="FollowUpTasks.aspx" style="color: #666; text-decoration: none; padding: 15px 0; border-bottom: 3px solid transparent; font-weight: 500;">
                📊 Follow-up Tasks
            </a>
        </div>
    </div>
    <div class="page-header">
        <h1 class="page-title">➕ Create New Task</h1>
        <asp:HyperLink ID="lnkBack" runat="server" NavigateUrl="~/Pages/FollowUpTasks.aspx" CssClass="back-link">
            ← Back to Tasks
        </asp:HyperLink>
    </div>

    <div class="form-card">
        <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false"></asp:Label>

        <div class="info-box">
            <p>📌 <strong>Note:</strong> Created Date will be set automatically to today's date.</p>
            <p>📌 <strong>Status</strong> will be set to "New" by default.</p>
        </div>

        <div class="form-group">
            <label class="form-label">Title <span class="required">*</span></label>
            <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" MaxLength="200" placeholder="Enter task title"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvTitle" runat="server" 
                ControlToValidate="txtTitle" 
                ErrorMessage="Task title is required" 
                CssClass="validation-error"
                Display="Dynamic">
            </asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <label class="form-label">Description</label>
            <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" CssClass="form-control" placeholder="Enter task description (optional)"></asp:TextBox>
        </div>

        <div class="form-group">
            <label class="form-label">Assign To <span class="required">*</span></label>
            <asp:DropDownList ID="ddlAssignTo" runat="server" CssClass="form-control">
                <asp:ListItem Value="0" Text="-- Select Member --"></asp:ListItem>
            </asp:DropDownList>
            <asp:RequiredFieldValidator ID="rfvAssignTo" runat="server" 
                ControlToValidate="ddlAssignTo" 
                InitialValue="0"
                ErrorMessage="Please select a member to assign this task" 
                CssClass="validation-error"
                Display="Dynamic">
            </asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <label class="form-label">Attachment (Optional)</label>
            <asp:FileUpload ID="fuAttachment" runat="server" CssClass="file-upload-input" />
            <div class="file-info">
                📎 Allowed file types: PDF, Word, Excel, Images (Max size: 10MB)
            </div>
        </div>

        <div class="form-actions">
            <asp:Button ID="btnCreate" runat="server" Text="✓ Create Task" CssClass="btn btn-success" OnClick="btnCreate_Click" />
            <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary" OnClick="btnCancel_Click" CausesValidation="false" />
        </div>
    </div>
</asp:Content>