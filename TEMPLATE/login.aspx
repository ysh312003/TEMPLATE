<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="TEMPLATE.login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
    <tr>
        <td>
            <asp:Label ID="Label1" runat="server" Text="Username"></asp:Label>
        </td>
        <td>
            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>
            <asp:Label ID="Label2" runat="server" Text="Password"></asp:Label>
        </td>
        <td>
            <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Login" />
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>
            <asp:Label ID="Label3" runat="server" Text="Login Message"></asp:Label>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
</table>
</asp:Content>--%>


<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="TEMPLATE.login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">

        .login-page {
            background: #f8f5f3;
            padding: 90px 20px;
            min-height: 620px;
            font-family: 'Montserrat', sans-serif;
        }

        .login-card {
            max-width: 460px;
            margin: 0 auto;
            background: #ffffff;
            padding: 50px 45px;
            border-radius: 8px;
            box-shadow: 0 12px 40px rgba(65, 45, 45, 0.08);
            border-top: 4px solid #b77b70;
        }

        .login-heading {
            text-align: center;
            margin-bottom: 38px;
        }

        .login-heading h2 {
            color: #352d2b;
            font-size: 30px;
            font-weight: 600;
            letter-spacing: 1px;
            margin-bottom: 10px;
        }

        .login-heading p {
            color: #968782;
            font-size: 12px;
            letter-spacing: 1px;
        }

        .login-form-row {
            margin-bottom: 25px;
        }

        .login-label {
            display: block;
            color: #514441;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .login-input {
            width: 100%;
            height: 48px;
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

        .login-input:focus {
            border-color: #b77b70;
            box-shadow: 0 0 0 3px rgba(183, 123, 112, 0.10);
        }

        .login-button {
            width: 100%;
            height: 49px;
            background: #9f655c;
            color: #ffffff;
            border: none;
            border-radius: 4px;
            font-size: 13px;
            font-weight: 600;
            letter-spacing: 1.5px;
            cursor: pointer;
            margin-top: 12px;
            transition: 0.3s;
        }

        .login-button:hover {
            background: #75483f;
        }

        .login-message {
            display: block;
            text-align: center;
            margin-top: 22px;
            color: #9f655c;
            font-size: 13px;
        }

        @media (max-width: 600px) {
            .login-card {
                padding: 35px 25px;
            }

            .login-heading h2 {
                font-size: 25px;
            }
        }

    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="login-page">

        <div class="login-card">

            <div class="login-heading">
                <h2>Welcome Back</h2>
                <p>SIGN IN TO YOUR ACCOUNT</p>
            </div>

            <div class="login-form-row">
                <asp:Label ID="Label1" runat="server"
                    Text="Username" CssClass="login-label"></asp:Label>

                <asp:TextBox ID="TextBox1" runat="server"
                    CssClass="login-input"></asp:TextBox>
            </div>

            <div class="login-form-row">
                <asp:Label ID="Label2" runat="server"
                    Text="Password" CssClass="login-label"></asp:Label>

                <asp:TextBox ID="TextBox2" runat="server"
                    TextMode="Password" CssClass="login-input"></asp:TextBox>
            </div>

            <asp:Button ID="Button1" runat="server"
                Text="LOGIN"
                CssClass="login-button"
                OnClick="Button1_Click" />

            <asp:Label ID="Label3" runat="server"
               Text=""
               CssClass="login-message"
               Visible ="false"></asp:Label>

        </div>

    </div>

</asp:Content>

