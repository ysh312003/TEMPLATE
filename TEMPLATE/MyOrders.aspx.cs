using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace TEMPLATE
{
    public partial class MyOrders : System.Web.UI.Page
    {
        DBConnectionclass db = new DBConnectionclass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int userid = Convert.ToInt32(Session["userid"]);

                string s = "SELECT order_table.order_id, " +
                           "order_table.bill_id, " +
                           "product_table.pro_name, " +
                           "order_table.quantity, " +
                           "order_table.subtotal, " +
                           "order_table.order_status " +
                           "FROM order_table " +
                           "INNER JOIN product_table ON order_table.pro_id = product_table.product_id " +
                           "WHERE order_table.user_id = " + userid +
                           " ORDER BY order_table.order_id DESC";

                DataSet ds = db.Fn_Adapter(s);

                GridView1.DataSource = ds;
                GridView1.DataBind();
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("userhomepage.aspx");
        }
    }
}