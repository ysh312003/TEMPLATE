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
    public partial class productdetails : System.Web.UI.Page
    {
        DBConnectionclass db = new DBConnectionclass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string id = Session["pro_id"].ToString();

                string s = "select * from product_table where pro_id=" + id;
                SqlDataReader dr = db.fn_reader(s);

                while (dr.Read())
                {
                    Image1.ImageUrl = dr["pro_image"].ToString();
                    Label1.Text = dr["pro_name"].ToString();
                    Label2.Text = dr["pro_desc"].ToString();
                    Label3.Text = dr["pro_price"].ToString();

                    int stock = Convert.ToInt32(dr["stock"]);
                    DropDownList3.Items.Clear();

                    for (int i = 1; i <= stock; i++)
                    {
                        DropDownList3.Items.Add(i.ToString());
                    }

                    if (stock == 0)
                    {
                        DropDownList3.Items.Add("Out of Stock");
                        Button1.Enabled = false;
                    }
                    else
                    {
                        Button1.Enabled = true;
                    }


                    int cateid = Convert.ToInt32(dr["cate_id"]);

                    DropDownList1.Items.Clear();

                    if (cateid == 5 || cateid == 6 || cateid == 7 || cateid == 9)
                    {

                        DropDownList1.Items.Add("Select Size");
                        DropDownList1.Items.Add("S");
                        DropDownList1.Items.Add("M");
                        DropDownList1.Items.Add("L");
                        DropDownList1.Items.Add("XL");
                        DropDownList1.Items.Add("XXL");
                    }
                    else if (cateid == 12)
                    {

                        DropDownList1.Items.Add("Select Size");
                        DropDownList1.Items.Add("6");
                        DropDownList1.Items.Add("7");
                        DropDownList1.Items.Add("8");
                        DropDownList1.Items.Add("9");
                        DropDownList1.Items.Add("10");
                    }
                    else
                    {

                        DropDownList1.Items.Add("Size Not Applicable");
                    }
                }
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            int userid = Convert.ToInt32(Session["userid"]);

            string total = "select ISNULL(sum(subtotal), 0) from cart_table where user_id=" + userid + " and cart_status=1";
            string billtotal = db.fn_scalar(total);
            if (Convert.ToDecimal(billtotal) <= 0)
            {
                Response.Write("<script>alert('Your cart is empty. Please add products first.');</script>");
                return;
            }

            string bill = "insert into bill_table (user_id, bill_data, total_amount) " + " values (" + userid + ", GETDATE(), " + billtotal + ")";
            db.fn_nonquery(bill);

            string getbill = "select max(bill_id) from bill_table where user_id=" + userid;
            int billid = Convert.ToInt32(db.fn_scalar(getbill));
            Session["billid"] = billid;

            string s = "select cart_id from cart_table where user_id=" + userid + " and cart_status=1";

            SqlDataReader dr = db.fn_reader(s);

            List<int> prolist = new List<int>();

            while (dr.Read())
            {
                prolist.Add(Convert.ToInt32(dr["cart_id"]));
            }
            dr.Close();

            foreach (int pid in prolist)
            {
                string s1 = "select pro_id,quantity,subtotal from cart_table where cart_id=" + pid + " and user_id=" + userid + " " +
                    "and cart_status=1";

                int productid = 0;
                int qty = 0;
                int price = 0;

                SqlDataReader dr1 = db.fn_reader(s1);
                while (dr1.Read())
                {
                    productid = Convert.ToInt32(dr1["pro_id"]);
                    qty = Convert.ToInt32(dr1["quantity"]);
                    price = Convert.ToInt32(dr1["subtotal"]);
                }
                dr1.Close();

                string ins = "insert into order_table(bill_id,pro_id,user_id,order_status,system_date,quantity,subtotal) " +
                    "values(" + billid + "," + productid + "," + userid + ",'pending',GETDATE()," + qty + "," + price + ")";
                db.fn_nonquery(ins);

                string up = "update cart_table set cart_status=0 where cart_id=" + pid + " and user_id=" + userid;
                db.fn_nonquery(up);
            }

            Response.Redirect("OrderPage.aspx");
        }
    }
}
   