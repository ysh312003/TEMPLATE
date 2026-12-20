<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="UserAccountDetails.aspx.cs" Inherits="TEMPLATE.UserAccountDetails" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            height: 32px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Label ID="Label1" runat="server" Text="CUSTOMER ACCOUNT DETAILS"></asp:Label>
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
            <td>
                <asp:Label ID="Label2" runat="server" Text="Name"></asp:Label>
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
                <asp:Label ID="Label3" runat="server" Text="Address"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">
                <asp:Label ID="Label4" runat="server" Text="Phone Number"></asp:Label>
            </td>
            <td class="auto-style1">
                <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
            </td>
            <td class="auto-style1"></td>
            <td class="auto-style1"></td>
            <td class="auto-style1"></td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label5" runat="server" Text="Email"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label6" runat="server" Text="Account Number"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label7" runat="server" Text="Total Amount"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="TextBox6" runat="server"></asp:TextBox>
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
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Submit" />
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
                <asp:Label ID="Label8" runat="server" Text="Payment message appears here"></asp:Label>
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
    </table>
</asp:Content>--%>



<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="UserAccountDetails.aspx.cs" Inherits="TEMPLATE.UserAccountDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">

        .account-page {
            background: #faf9f7;
            padding: 65px 20px;
            min-height: 650px;
            font-family: 'DM Sans', Arial, sans-serif;
        }

        .account-card {
            max-width: 680px;
            margin: 0 auto;
            background: #ffffff;
            padding: 45px 55px;
            border-radius: 12px;
            box-shadow: 0 8px 35px rgba(48,43,41,0.09);
            border-top: 5px solid #884d5b;
        }

        .account-heading {
            text-align: center;
            margin-bottom: 12px;
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 32px;
            font-weight: 600;
            color: #302b29;
        }

        .account-subtitle {
            text-align: center;
            color: #817773;
            font-size: 14px;
            margin-bottom: 35px;
        }

        .account-table {
            width: 100%;
            border-collapse: collapse;
        }

        .account-table td {
            padding: 12px 8px;
            vertical-align: middle;
        }

        .account-label {
            display: block;
            color: #403735;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 5px;
        }

        .account-input {
            width: 100%;
            box-sizing: border-box;
            height: 45px;
            padding: 10px 14px;
            border: 1px solid #e3d9d8;
            border-radius: 6px;
            background: #fcfbfa;
            color: #302b29;
            font-size: 14px;
            outline: none;
        }

        .account-input:focus {
            border-color: #884d5b;
            box-shadow: 0 0 0 3px rgba(136,77,91,0.10);
        }

        .amount-input {
            background: #f7eff1;
            color: #884d5b;
            font-weight: bold;
        }

        .payment-button {
            display: block;
            width: 100%;
            height: 49px;
            background: #884d5b;
            color: #ffffff;
            border: none;
            border-radius: 6px;
            font-size: 15px;
            font-weight: 600;
            letter-spacing: 1px;
            cursor: pointer;
            margin-top: 22px;
            transition: background 0.3s ease;
        }

        .payment-button:hover {
            background: #302b29;
        }

        .payment-message {
            display: block;
            text-align: center;
            color: #884d5b;
            font-size: 14px;
            font-weight: 600;
            margin-top: 22px;
            line-height: 1.6;
        }

        .account-note {
            text-align: center;
            color: #99908c;
            font-size: 12px;
            margin-top: 25px;
        }

        @media screen and (max-width: 600px) {
            .account-card {
                padding: 30px 20px;
            }

            .account-heading {
                font-size: 25px;
            }
        }

    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="account-page">

        <div class="account-card">

            <div class="account-heading">
                Customer Account Details
            </div>

            <div class="account-subtitle">
                Review your information and complete your purchase securely.
            </div>


            <table class="account-table">

                <tr>
                    <td>
                        <asp:Label ID="Label2" runat="server"
                            Text="Full Name"
                            CssClass="account-label">
                        </asp:Label>

                        <asp:TextBox ID="TextBox1" runat="server"
                            CssClass="account-input">
                        </asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>
                        <asp:Label ID="Label3" runat="server"
                            Text="Address"
                            CssClass="account-label">
                        </asp:Label>

                        <asp:TextBox ID="TextBox2" runat="server"
                            CssClass="account-input">
                        </asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>
                        <asp:Label ID="Label4" runat="server"
                            Text="Phone Number"
                            CssClass="account-label">
                        </asp:Label>

                        <asp:TextBox ID="TextBox3" runat="server"
                            CssClass="account-input">
                        </asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>
                        <asp:Label ID="Label5" runat="server"
                            Text="Email Address"
                            CssClass="account-label">
                        </asp:Label>

                        <asp:TextBox ID="TextBox4" runat="server"
                            CssClass="account-input">
                        </asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>
                        <asp:Label ID="Label6" runat="server"
                            Text="Bank Account Number"
                            CssClass="account-label">
                        </asp:Label>

                        <asp:TextBox ID="TextBox5" runat="server"
                            CssClass="account-input">
                        </asp:TextBox>
                    </td>
                </tr>

                <tr>
                    <td>
                        <asp:Label ID="Label7" runat="server"
                            Text="Total Amount (₹)"
                            CssClass="account-label">
                        </asp:Label>

                        <asp:TextBox ID="TextBox6" runat="server"
                            CssClass="account-input amount-input">
                        </asp:TextBox>
                    </td>
                </tr>

            </table>


            <asp:Button ID="Button1" runat="server"
                Text="COMPLETE PAYMENT"
                CssClass="payment-button"
                OnClick="Button1_Click" />


            <asp:Label ID="Label8" runat="server"
                Text=""
                CssClass="payment-message">
            </asp:Label>


            <div class="account-note">
                Thank you for shopping with Violet Online Shop.
            </div>

        </div>

    </div>

</asp:Content>

