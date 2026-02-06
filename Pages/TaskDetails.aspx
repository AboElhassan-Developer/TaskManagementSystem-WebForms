<%@ Page Title="Task Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TaskDetails.aspx.cs" Inherits="TaskManagementSystem.TaskDetails" %>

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

        .task-details-card {
            background: white;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }

        .detail-row {
            margin-bottom: 25px;
        }

        .detail-label {
            font-weight: 600;
            color: #333;
            margin-bottom: 8px;
            display: block;
        }

        .detail-value {
            color: #666;
            font-size: 15px;
            line-height: 1.6;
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

        .form-control:disabled {
            background: #f5f5f5;
            cursor: not-allowed;
        }

        textarea.form-control {
            min-height: 120px;
            resize: vertical;
        }

        .status-badge {
            display: inline-block;
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
        }

        .status-new {
            background: #fed7d7;
            color: #c53030;
        }

        .status-inprogress {
            background: #feebc8;
            color: #c05621;
        }

        .status-completed {
            background: #c6f6d5;
            color: #22543d;
        }

        .attachment-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-top: 10px;
        }

        .attachment-link {
            color: #667eea;
            text-decoration: none;
            font-weight: 500;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .attachment-link:hover {
            text-decoration: underline;
        }

        .actions-panel {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-top: 30px;
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 12px 25px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s;
        }

        .btn-primary {
            background: #667eea;
            color: white;
        }

        .btn-primary:hover {
            background: #5568d3;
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

        .alert-warning {
            background: #fff3cd;
            color: #856404;
            border: 1px solid #ffeaa7;
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }

        .info-item {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
        }

        .info-item-label {
            font-size: 12px;
            color: #999;
            text-transform: uppercase;
            margin-bottom: 5px;
        }

        .info-item-value {
            font-size: 16px;
            color: #333;
            font-weight: 600;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1 class="page-title">📋 Task Details</h1>
        <asp:HyperLink ID="lnkBack" runat="server" CssClass="back-link">← Back to Tasks</asp:HyperLink>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="alert" Visible="false"></asp:Label>

    <div class="task-details-card">
        <div class="detail-row">
            <span class="detail-label">Task ID</span>
            <asp:Label ID="lblTaskId" runat="server" CssClass="detail-value"></asp:Label>
        </div>

        <div class="detail-row">
            <span class="detail-label">Title</span>
            <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" MaxLength="200"></asp:TextBox>
        </div>

        <div class="detail-row">
            <span class="detail-label">Description</span>
            <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="info-grid">
            <div class="info-item">
                <div class="info-item-label">Status</div>
                <div class="info-item-value">
                    <asp:Label ID="lblStatus" runat="server" CssClass="status-badge"></asp:Label>
                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control" Visible="false" style="margin-top: 10px;">
                        <asp:ListItem Value="New" Text="New"></asp:ListItem>
                        <asp:ListItem Value="InProgress" Text="In Progress"></asp:ListItem>
                        <asp:ListItem Value="Completed" Text="Completed"></asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <div class="info-item">
                <div class="info-item-label">Assigned To</div>
                <div class="info-item-value">
                    <asp:Label ID="lblAssignedTo" runat="server"></asp:Label>
                    <asp:DropDownList ID="ddlAssignedTo" runat="server" CssClass="form-control" Visible="false" style="margin-top: 10px;"></asp:DropDownList>
                </div>
            </div>

            <div class="info-item">
                <div class="info-item-label">Created Date</div>
                <div class="info-item-value">
                    <asp:Label ID="lblCreatedDate" runat="server"></asp:Label>
                </div>
            </div>

            <div class="info-item">
                <div class="info-item-label">Assigned Date</div>
                <div class="info-item-value">
                    <asp:Label ID="lblAssignedDate" runat="server"></asp:Label>
                </div>
            </div>

            <div class="info-item">
                <div class="info-item-label">Created By</div>
                <div class="info-item-value">
                    <asp:Label ID="lblCreatedBy" runat="server"></asp:Label>
                </div>
            </div>
        </div>

        <asp:Panel ID="pnlAttachment" runat="server" CssClass="detail-row" Visible="false">
            <span class="detail-label">Attachment</span>
            <div class="attachment-section">
                <asp:HyperLink ID="lnkAttachment" runat="server" CssClass="attachment-link" Target="_blank">
                    📎 <asp:Label ID="lblAttachmentName" runat="server"></asp:Label>
                </asp:HyperLink>
            </div>
        </asp:Panel>
    </div>

    <div class="actions-panel">
        <asp:Button ID="btnSave" runat="server" Text="💾 Save Changes" CssClass="btn btn-success" OnClick="btnSave_Click" Visible="false" />
        <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary" OnClick="btnCancel_Click" />
    </div>
</asp:Content>