<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="adminregister.aspx.cs" Inherits="TEMPLATE.adminregister" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 266px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">
                <asp:Label ID="Label1" runat="server" Text="Full Name"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">
                <asp:Label ID="Label2" runat="server" Text="Email Address"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">
                <asp:Label ID="Label3" runat="server" Text="Username"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">
                <asp:Label ID="Label4" runat="server" Text="Password"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Register" />
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>
                <asp:Label ID="Label5" runat="server" Text="Label"></asp:Label>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>--%>



<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="adminregister.aspx.cs" Inherits="TEMPLATE.adminregister" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">

        .admin-page {
            background: #f8f5f3;
            padding: 75px 20px;
            min-height: 650px;
            font-family: 'Montserrat', sans-serif;
        }

        .admin-card {
            max-width: 560px;
            margin: 0 auto;
            background: #ffffff;
            padding: 45px 55px;
            border-radius: 8px;
            box-shadow: 0 12px 40px rgba(65, 45, 45, 0.08);
            border-top: 4px solid #b77b70;
        }

        .admin-heading {
            text-align: center;
            margin-bottom: 35px;
        }

        .admin-heading h2 {
            color: #352d2b;
            font-size: 30px;
            font-weight: 600;
            letter-spacing: 1px;
            margin-bottom: 10px;
        }

        .admin-heading p {
            color: #968782;
            font-size: 13px;
            letter-spacing: 1px;
        }

        .admin-form-row {
            margin-bottom: 22px;
        }

        .admin-label {
            display: block;
            color: #514441;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 9px;
        }

        .admin-input {
            width: 100%;
            height: 46px;
            padding: 10px 14px;
            border: 1px solid #e5dcd8;
            border-radius: 4px;
            background: #fdfcfc;
            color: #352d2b;
            font-size: 14px;
            box-sizing: border-box;
            outline: none;
            transition: 0.3s;
        }

        .admin-input:focus {
            border-color: #b77b70;
            box-shadow: 0 0 0 3px rgba(183, 123, 112, 0.10);
        }

        .admin-button {
            width: 100%;
            height: 48px;
            background: #9f655c;
            color: #ffffff;
            border: none;
            border-radius: 4px;
            font-size: 13px;
            font-weight: 600;
            letter-spacing: 1.5px;
            cursor: pointer;
            margin-top: 10px;
            transition: 0.3s;
        }

        .admin-button:hover {
            background: #75483f;
        }

        .admin-message {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #9f655c;
            font-size: 13px;
        }

        @media (max-width: 600px) {
            .admin-card {
                padding: 35px 25px;
            }

            .admin-heading h2 {
                font-size: 25px;
            }
        }

    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="admin-page">

        <div class="admin-card">

            <div class="admin-heading">
                <h2>Admin Registration</h2>
                <p>CREATE YOUR ADMIN ACCOUNT</p>
            </div>

            <div class="admin-form-row">
                <asp:Label ID="Label1" runat="server"
                    Text="Full Name" CssClass="admin-label"></asp:Label>

                <asp:TextBox ID="TextBox1" runat="server"
                    CssClass="admin-input"></asp:TextBox>
            </div>

            <div class="admin-form-row">
                <asp:Label ID="Label2" runat="server"
                    Text="Email Address" CssClass="admin-label"></asp:Label>

                <asp:TextBox ID="TextBox2" runat="server"
                    TextMode="Email" CssClass="admin-input"></asp:TextBox>
            </div>

            <div class="admin-form-row">
                <asp:Label ID="Label3" runat="server"
                    Text="Username" CssClass="admin-label"></asp:Label>

                <asp:TextBox ID="TextBox3" runat="server"
                    CssClass="admin-input"></asp:TextBox>
            </div>

            <div class="admin-form-row">
                <asp:Label ID="Label4" runat="server"
                    Text="Password" CssClass="admin-label"></asp:Label>

                <asp:TextBox ID="TextBox4" runat="server"
                    TextMode="Password" CssClass="admin-input"></asp:TextBox>
            </div>

            <asp:Button ID="Button1" runat="server"
                Text="REGISTER"
                CssClass="admin-button"
                OnClick="Button1_Click" />

            <asp:Label ID="Label5" runat="server"
                CssClass="admin-message"></asp:Label>

        </div>

    </div>

</asp:Content>
