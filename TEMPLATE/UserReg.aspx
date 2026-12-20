<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="UserReg.aspx.cs" Inherits="TEMPLATE.UserReg" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>
            <asp:Label ID="Label1" runat="server" Text="User Name"></asp:Label>
        </td>
        <td>
            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>
            <asp:Label ID="Label2" runat="server" Text="Email"></asp:Label>
        </td>
        <td>
            <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>
            <asp:Label ID="Label3" runat="server" Text="Address"></asp:Label>
        </td>
        <td>
            <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>
            <asp:Label ID="Label4" runat="server" Text="Phone Number"></asp:Label>
        </td>
        <td>
            <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>
            <asp:Label ID="Label6" runat="server" Text="Login Username"></asp:Label>
        </td>
        <td>
            <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
        </td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>
            <asp:Label ID="Label7" runat="server" Text="Login Password"></asp:Label>
        </td>
        <td>
            <asp:TextBox ID="TextBox6" runat="server"></asp:TextBox>
        </td>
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
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Register" />
        </td>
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
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>
            <asp:Label ID="Label5" runat="server" Text="Registration Message"></asp:Label>
        </td>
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
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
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
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
</table>
</asp:Content>--%>


<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="UserReg.aspx.cs" Inherits="TEMPLATE.UserReg" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">

        .user-page {
            background: #f8f5f3;
            padding: 65px 20px;
            min-height: 700px;
            font-family: 'Montserrat', sans-serif;
        }

        .user-card {
            max-width: 560px;
            margin: 0 auto;
            background: #ffffff;
            padding: 40px 55px;
            border-radius: 8px;
            box-shadow: 0 12px 40px rgba(65, 45, 45, 0.08);
            border-top: 4px solid #b77b70;
        }

        .user-heading {
            text-align: center;
            margin-bottom: 30px;
        }

        .user-heading h2 {
            color: #352d2b;
            font-size: 30px;
            font-weight: 600;
            letter-spacing: 1px;
            margin-bottom: 10px;
        }

        .user-heading p {
            color: #968782;
            font-size: 13px;
            letter-spacing: 1px;
        }

        .user-form-row {
            margin-bottom: 19px;
        }

        .user-label {
            display: block;
            color: #514441;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .user-input {
            width: 100%;
            height: 44px;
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

        .user-input:focus {
            border-color: #b77b70;
            box-shadow: 0 0 0 3px rgba(183, 123, 112, 0.10);
        }

        .user-button {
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

        .user-button:hover {
            background: #75483f;
        }

        .user-message {
            display: block;
            text-align: center;
            margin-top: 18px;
            color: #9f655c;
            font-size: 13px;
        }

        @media (max-width: 600px) {
            .user-card {
                padding: 30px 25px;
            }

            .user-heading h2 {
                font-size: 25px;
            }
        }

    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="user-page">

        <div class="user-card">

            <div class="user-heading">
                <h2>Create Your Account</h2>
                <p>JOIN OUR ONLINE SHOPPING EXPERIENCE</p>
            </div>

            <div class="user-form-row">
                <asp:Label ID="Label1" runat="server"
                    Text="User Name" CssClass="user-label"></asp:Label>

                <asp:TextBox ID="TextBox1" runat="server"
                    CssClass="user-input"></asp:TextBox>
            </div>

            <div class="user-form-row">
                <asp:Label ID="Label2" runat="server"
                    Text="Email Address" CssClass="user-label"></asp:Label>

                <asp:TextBox ID="TextBox2" runat="server"
                    TextMode="Email" CssClass="user-input"></asp:TextBox>
            </div>

            <div class="user-form-row">
                <asp:Label ID="Label3" runat="server"
                    Text="Address" CssClass="user-label"></asp:Label>

                <asp:TextBox ID="TextBox3" runat="server"
                    CssClass="user-input"></asp:TextBox>
            </div>

            <div class="user-form-row">
                <asp:Label ID="Label4" runat="server"
                    Text="Phone Number" CssClass="user-label"></asp:Label>

                <asp:TextBox ID="TextBox4" runat="server"
                    TextMode="Phone" CssClass="user-input"></asp:TextBox>
            </div>

            <div class="user-form-row">
                <asp:Label ID="Label6" runat="server"
                    Text="Login Username" CssClass="user-label"></asp:Label>

                <asp:TextBox ID="TextBox5" runat="server"
                    CssClass="user-input"></asp:TextBox>
            </div>

            <div class="user-form-row">
                <asp:Label ID="Label7" runat="server"
                    Text="Login Password" CssClass="user-label"></asp:Label>

                <asp:TextBox ID="TextBox6" runat="server"
                    TextMode="Password" CssClass="user-input"></asp:TextBox>
            </div>

            <asp:Button ID="Button1" runat="server"
                Text="REGISTER"
                CssClass="user-button"
                OnClick="Button1_Click" />

              <asp:Label ID="Label5" runat="server"
                 Text=""
                 CssClass="user-message"
                 Visible="false"></asp:Label>
        </div>

    </div>

</asp:Content>

