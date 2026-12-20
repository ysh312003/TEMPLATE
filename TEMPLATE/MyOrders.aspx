<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="MyOrders.aspx.cs" Inherits="TEMPLATE.MyOrders" %>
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
            <td>
  
  <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False">

    <Columns>
        <asp:BoundField DataField="order_id" HeaderText="Order ID" />
        <asp:BoundField DataField="bill_id" HeaderText="Bill ID" />
        <asp:BoundField DataField="pro_name" HeaderText="Product Name" />
        <asp:BoundField DataField="quantity" HeaderText="Quantity" />
        <asp:BoundField DataField="subtotal" HeaderText="Subtotal" />
        <asp:BoundField DataField="order_status" HeaderText="Order Status" />
    </Columns>

</asp:GridView>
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
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="HOME" />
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
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>--%>



<%@ Page Title="My Orders" Language="C#" MasterPageFile="~/Masterpage.Master" AutoEventWireup="true" CodeBehind="MyOrders.aspx.cs" Inherits="TEMPLATE.MyOrders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .orders-section {
            background: #f8f5f3;
            padding: 55px 20px 70px;
            min-height: 550px;
            font-family: 'Montserrat', sans-serif;
        }

        .orders-container {
            max-width: 1100px;
            margin: auto;
            background: #ffffff;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 5px 22px rgba(0,0,0,0.07);
        }

        .orders-heading {
            text-align: center;
            color: #9f655c;
            font-size: 30px;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .orders-subtitle {
            text-align: center;
            color: #777;
            font-size: 14px;
            margin-bottom: 30px;
        }

        .orders-grid {
            width: 100%;
            border-collapse: collapse;
            text-align: center;
            color: #555;
        }

        .orders-grid th {
            background: #b77b70;
            color: white;
            padding: 15px 10px;
            font-weight: 600;
        }

        .orders-grid td {
            padding: 14px 10px;
            border-bottom: 1px solid #eee;
        }

        .orders-grid tr:nth-child(even) {
            background: #fbf8f7;
        }

        .orders-grid tr:hover {
            background: #f5ece9;
        }

        .home-button {
            background: #9f655c;
            color: white;
            border: none;
            padding: 12px 32px;
            border-radius: 5px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            margin-top: 30px;
        }

        .home-button:hover {
            background: #805047;
        }

        .button-area {
            text-align: center;
        }

        @media screen and (max-width: 700px) {
            .orders-container {
                padding: 15px;
                overflow-x: auto;
            }

            .orders-grid {
                min-width: 650px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="orders-section">
        <div class="orders-container">

            <h2 class="orders-heading">My Orders</h2>

            <p class="orders-subtitle">
                View your order history and purchase details
            </p>

            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                CssClass="orders-grid"
                GridLines="None"
                EmptyDataText="You have not placed any orders yet.">

                <Columns>
                    <asp:BoundField DataField="order_id" HeaderText="Order ID" />
                    <asp:BoundField DataField="bill_id" HeaderText="Bill ID" />
                    <asp:BoundField DataField="pro_name" HeaderText="Product Name" />
                    <asp:BoundField DataField="quantity" HeaderText="Quantity" />
                    <asp:BoundField DataField="subtotal" HeaderText="Subtotal (₹)" />
                    <asp:BoundField DataField="order_status" HeaderText="Order Status" />
                </Columns>

            </asp:GridView>

            <div class="button-area">
                <asp:Button ID="Button1" runat="server"
                    Text="HOME"
                    CssClass="home-button"
                    OnClick="Button1_Click" />
            </div>

        </div>
    </div>

</asp:Content>

