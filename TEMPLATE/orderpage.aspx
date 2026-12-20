<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="orderpage.aspx.cs" Inherits="TEMPLATE.orderpage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 461px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="w-100">
        <tr>
            <td class="auto-style1">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False">
                    <Columns>
                        <asp:BoundField DataField="pro_name" HeaderText="Product Name" />
                        <asp:BoundField DataField="quantity" HeaderText="Quantity" />
                        <asp:BoundField DataField="subtotal" HeaderText="Subtotal" />
                    </Columns>
                </asp:GridView>
            </td>
            <td>&nbsp;</td>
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
            <td class="auto-style1">
                <asp:Label ID="Label1" runat="server" Text="Grand Total:"></asp:Label>
            </td>
            <td>
                &nbsp;</td>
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
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Continue to Payment" />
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
            <td>&nbsp;</td>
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
            <td>&nbsp;</td>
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
            <td>&nbsp;</td>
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
            <td>&nbsp;</td>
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
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>--%>



<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="orderpage.aspx.cs" Inherits="TEMPLATE.orderpage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">

        .order-page {
            background: #f8f5f3;
            padding: 70px 20px;
            min-height: 620px;
            font-family: 'Montserrat', sans-serif;
        }

        .order-card {
            max-width: 950px;
            margin: 0 auto;
            background: #ffffff;
            padding: 45px;
            border-radius: 8px;
            box-shadow: 0 12px 40px rgba(65, 45, 45, 0.08);
            border-top: 4px solid #b77b70;
        }

        .order-heading {
            text-align: center;
            margin-bottom: 35px;
        }

        .order-heading h2 {
            color: #352d2b;
            font-size: 30px;
            font-weight: 600;
            letter-spacing: 1px;
            margin-bottom: 10px;
        }

        .order-heading p {
            color: #968782;
            font-size: 12px;
            letter-spacing: 1px;
        }

        .order-grid {
            width: 100%;
            border-collapse: collapse;
            border: 1px solid #eee5e1;
            margin-bottom: 30px;
            color: #514441;
            font-size: 14px;
        }

        .order-grid th {
            background: #9f655c;
            color: #ffffff;
            padding: 17px 15px;
            text-align: left;
            font-size: 13px;
            font-weight: 600;
            letter-spacing: 0.5px;
            border: none;
        }

        .order-grid td {
            padding: 16px 15px;
            border-bottom: 1px solid #eee5e1;
            background: #ffffff;
        }

        .order-grid tr:nth-child(even) td {
            background: #fdf9f8;
        }

        .order-total {
            display: block;
            text-align: right;
            color: #75483f;
            font-size: 21px;
            font-weight: 600;
            padding: 18px 5px;
            border-top: 1px solid #eee5e1;
        }

        .order-payment {
            text-align: right;
            margin-top: 15px;
        }

        .order-button {
            min-width: 220px;
            height: 50px;
            padding: 0 25px;
            background: #9f655c;
            color: #ffffff;
            border: none;
            border-radius: 4px;
            font-size: 13px;
            font-weight: 600;
            letter-spacing: 1px;
            cursor: pointer;
            transition: 0.3s;
        }

        .order-button:hover {
            background: #75483f;
        }

        @media (max-width: 600px) {
            .order-card {
                padding: 25px 15px;
            }

            .order-heading h2 {
                font-size: 25px;
            }

            .order-grid {
                font-size: 12px;
            }

            .order-grid th,
            .order-grid td {
                padding: 12px 8px;
            }

            .order-total {
                font-size: 18px;
            }

            .order-payment {
                text-align: center;
            }

            .order-button {
                width: 100%;
            }
        }

    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="order-page">

        <div class="order-card">

            <div class="order-heading">
                <h2>Order Summary</h2>
                <p>REVIEW YOUR PURCHASE</p>
            </div>

            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                CssClass="order-grid"
                GridLines="None"
                Width="100%">

                <Columns>
                    <asp:BoundField DataField="pro_name"
                        HeaderText="Product Name" />

                    <asp:BoundField DataField="quantity"
                        HeaderText="Quantity" />

                    <asp:BoundField DataField="subtotal"
                        HeaderText="Subtotal" />
                </Columns>

            </asp:GridView>

            <asp:Label ID="Label1" runat="server"
                Text="Grand Total:"
                CssClass="order-total"></asp:Label>

            <div class="order-payment">

                <asp:Button ID="Button1" runat="server"
                    OnClick="Button1_Click"
                    Text="CONTINUE TO PAYMENT"
                    CssClass="order-button" />

            </div>

        </div>

    </div>

</asp:Content>

