<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="OrderSuccess.aspx.cs" Inherits="TEMPLATE.OrderSuccess" %>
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
                <asp:Label ID="Label1" runat="server" Text="Customer Name:"></asp:Label>
            </td>
            <td>
                <asp:Label ID="Label6" runat="server" Text="Label"></asp:Label>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label2" runat="server" Text="Order ID(s):"></asp:Label>
            </td>
            <td>
                <asp:Label ID="Label7" runat="server" Text="Label"></asp:Label>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label3" runat="server" Text="Bill ID:"></asp:Label>
            </td>
            <td>
                <asp:Label ID="Label8" runat="server" Text="Label"></asp:Label>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label4" runat="server" Text="Total Amount:"></asp:Label>
            </td>
            <td>
                <asp:Label ID="Label9" runat="server" Text="Label"></asp:Label>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="Label5" runat="server" Text="Order Status:"></asp:Label>
            </td>
            <td>
                <asp:Label ID="Label10" runat="server" Text="Label"></asp:Label>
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
            <td>
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="HOME" />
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
                <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="MY ORDERS" />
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
                <asp:Label ID="Label11" runat="server" Text="ORDER SUCCESSFUL!"></asp:Label>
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
    </table>
</asp:Content>--%>



<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="OrderSuccess.aspx.cs" Inherits="TEMPLATE.OrderSuccess" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .success-page {
            background: #f8f5f3;
            padding: 55px 15px;
            min-height: 550px;
            font-family: 'Montserrat', Arial, sans-serif;
        }

        .success-card {
            max-width: 720px;
            margin: 0 auto;
            background: #ffffff;
            padding: 45px 50px;
            border-radius: 14px;
            box-shadow: 0 8px 30px rgba(80, 50, 45, 0.09);
            border: 1px solid #eee4e0;
        }

        .success-icon {
            width: 68px;
            height: 68px;
            line-height: 68px;
            margin: 0 auto 18px;
            border-radius: 50%;
            background: #edf5ee;
            color: #477b54;
            font-size: 36px;
            text-align: center;
        }

        .success-heading {
            color: #9f655c;
            font-size: 27px;
            font-weight: 600;
            text-align: center;
            margin-bottom: 10px;
        }

        .success-subtitle {
            color: #88807d;
            text-align: center;
            font-size: 14px;
            margin-bottom: 32px;
        }

        .details-table {
            width: 100%;
            border-collapse: collapse;
            margin: 15px 0 30px;
        }

        .details-table td {
            padding: 17px 15px;
            border-bottom: 1px solid #eee8e5;
            font-size: 14px;
        }

        .details-table td:first-child {
            color: #77706d;
            font-weight: 600;
            width: 42%;
        }

        .details-table td:last-child {
            color: #37302e;
            font-weight: 600;
        }

        .paid-status {
            color: #477b54 !important;
            font-weight: 700 !important;
            text-transform: uppercase;
        }

        .success-message {
            text-align: center;
            color: #477b54;
            font-size: 17px;
            font-weight: 600;
            margin: 25px 0;
        }

        .button-area {
            display: flex;
            justify-content: center;
            gap: 15px;
            flex-wrap: wrap;
            margin-top: 25px;
        }

        .success-button {
            background: #a96f65;
            color: #ffffff !important;
            border: none;
            padding: 13px 28px;
            border-radius: 5px;
            font-size: 12px;
            font-weight: 600;
            letter-spacing: 1px;
            cursor: pointer;
        }

        .success-button:hover {
            background: #85534c;
        }

        .secondary-button {
            background: #ffffff;
            color: #9f655c !important;
            border: 1px solid #b77b70;
        }

        .secondary-button:hover {
            background: #f8f0ed;
        }

        @media screen and (max-width: 600px) {
            .success-card {
                padding: 30px 18px;
            }

            .details-table td {
                padding: 13px 8px;
                font-size: 13px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="success-page">
        <div class="success-card">

            <div class="success-icon">&#10003;</div>

            <div class="success-heading">
                ORDER SUCCESSFUL!
            </div>

            <div class="success-subtitle">
                Thank you for shopping with Violet Online Shop.
                Your payment has been completed successfully.
            </div>

            <table class="details-table">
                <tr>
                    <td>Customer Name</td>
                    <td>
                        <asp:Label ID="Label6" runat="server"></asp:Label>
                    </td>
                </tr>

                <tr>
                    <td>Order ID(s)</td>
                    <td>
                        <asp:Label ID="Label7" runat="server"></asp:Label>
                    </td>
                </tr>

                <tr>
                    <td>Bill ID</td>
                    <td>
                        <asp:Label ID="Label8" runat="server"></asp:Label>
                    </td>
                </tr>

                <tr>
                    <td>Total Amount</td>
                    <td>
                        ₹<asp:Label ID="Label9" runat="server"></asp:Label>
                    </td>
                </tr>

                <tr>
                    <td>Order Status</td>
                    <td>
                        <asp:Label ID="Label10" runat="server" CssClass="paid-status"></asp:Label>
                    </td>
                </tr>
            </table>

            <div class="success-message">
                Your order has been placed successfully.
            </div>

            <div class="button-area">
                <asp:Button ID="Button1" runat="server"
                    Text="CONTINUE SHOPPING"
                    CssClass="success-button"
                    OnClick="Button1_Click" />

                <asp:Button ID="Button2" runat="server"
                    Text="MY ORDERS"
                    CssClass="success-button secondary-button"
                    OnClick="Button2_Click" />
            </div>

        </div>
    </div>

</asp:Content>

