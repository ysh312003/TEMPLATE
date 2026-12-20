<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="AddAccountDetails.aspx.cs" Inherits="TEMPLATE.AddAccountDetails" %>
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
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label1" runat="server" Text="Account Number"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label2" runat="server" Text="IFSC Code"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label3" runat="server" Text="Balance"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
            </td>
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
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Button ID="Button1" runat="server" Text="Submit" />
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Label ID="Label4" runat="server" Text="Label"></asp:Label>
            </td>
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
        </tr>
        <tr>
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
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>--%>




<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="AddAccountDetails.aspx.cs" Inherits="TEMPLATE.AddAccountDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">

        .account-page {
            background: #f8f5f3;
            padding: 55px 20px;
            min-height: 550px;
            font-family: 'Montserrat', sans-serif;
        }

        .account-card {
            max-width: 700px;
            margin: auto;
            background: #ffffff;
            padding: 35px 45px;
            border: 1px solid #eadbd7;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(80, 50, 40, 0.07);
        }

        .account-heading {
            text-align: center;
            color: #352d2b;
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 12px;
            letter-spacing: 1px;
        }

        .account-heading span {
            color: #9f655c;
        }

        .account-subtitle {
            text-align: center;
            color: #968782;
            font-size: 13px;
            margin-bottom: 30px;
        }

        .account-form {
            width: 100%;
            border-collapse: collapse;
        }

        .account-form td {
            padding: 15px 10px;
            vertical-align: middle;
        }

        .account-form td:first-child {
            width: 35%;
        }

        .account-form td:nth-child(2) {
            width: 65%;
        }

        .account-form label {
            color: #514541;
            font-size: 14px;
            font-weight: 600;
        }

        .account-form input[type=text] {
            width: 100%;
            padding: 12px 13px;
            border: 1px solid #e2cbc6;
            border-radius: 6px;
            background: #fffdfc;
            color: #514541;
            font-family: 'Montserrat', sans-serif;
            font-size: 13px;
            box-sizing: border-box;
        }

        .account-form input:focus {
            outline: none;
            border-color: #9f655c;
        }

        .account-button {
            background: #9f655c;
            color: #ffffff;
            border: none;
            border-radius: 6px;
            padding: 13px 32px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s ease;
        }

        .account-button:hover {
            background: #75483f;
        }

        .account-message {
            color: #75483f;
            font-size: 14px;
            font-weight: 600;
        }

        @media screen and (max-width: 600px) {
            .account-card {
                padding: 22px 15px;
            }

            .account-form td {
                display: block;
                width: 100% !important;
                box-sizing: border-box;
            }
        }

    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="account-page">

        <div class="account-card">

            <h2 class="account-heading">
                ACCOUNT <span>DETAILS</span>
            </h2>

            <p class="account-subtitle">
                Enter your bank account information
            </p>

            <table class="account-form">

                <tr>
                    <td>
                        <asp:Label ID="Label1" runat="server" Text="Account Number"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>
                        <asp:Label ID="Label2" runat="server" Text="IFSC Code"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>
                        <asp:Label ID="Label3" runat="server" Text="Balance"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td></td>
                    <td>
                        <asp:Button ID="Button1" runat="server"
                            Text="Submit"
                            CssClass="account-button"
                            OnClick="Button1_Click" />
                    </td>
                </tr>

                <tr>
                    <td></td>
                    <td>
                        <asp:Label ID="Label4" runat="server"
                            Text="Label"
                            CssClass="account-message">
                        </asp:Label>
                    </td>
                </tr>

            </table>

        </div>

    </div>

</asp:Content>

