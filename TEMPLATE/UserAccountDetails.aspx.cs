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
    public partial class UserAccountDetails : System.Web.UI.Page
    {
        DBConnectionclass db = new DBConnectionclass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["logtype"] == null || Session["logtype"].ToString() != "user")
            {
                Response.Redirect("adminhome.aspx");
                return;
            }
            if (!IsPostBack)
            {
                int userid = Convert.ToInt32(Session["userid"]);
                int billid = Convert.ToInt32(Session["billid"]);

                string s1 = "select user_name from user_table where user_id=" + userid;
                TextBox1.Text = db.fn_scalar(s1);

                string s2 = "select user_address from user_table where user_id=" + userid;
                TextBox2.Text = db.fn_scalar(s2);

                string s3 = "select user_phoneno from user_table where user_id=" + userid;
                TextBox3.Text = db.fn_scalar(s3);

                string s4 = "select user_email from user_table where user_id=" + userid;
                TextBox4.Text = db.fn_scalar(s4);

                string s5 = "select acc_no from details_table where user_id=" + userid;
                TextBox5.Text = db.fn_scalar(s5);

                string s6 = "select total_amount from bill_table where user_id=" + userid + " and bill_id=" + billid;
                TextBox6.Text = db.fn_scalar(s6);
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            int userid = Convert.ToInt32(Session["userid"]);
            int billid = Convert.ToInt32(Session["billid"]);

            string s = "select total_amount from bill_table where bill_id=" + billid + " and user_id=" + userid;
            string amountValue = db.fn_scalar(s);

            if (string.IsNullOrEmpty(amountValue))
            {
                Label8.Text = "Bill amount not found. Check bill_table.";
                return;
            }

            int amount = Convert.ToInt32(amountValue);

            string s1 = "select acc_no from details_table where user_id=" + userid;
            string accno = db.fn_scalar(s1);

            string s2 = "select order_id from order_table where user_id=" + userid +
                        " and order_status='pending' and bill_id=" + billid;

            SqlDataReader dr = db.fn_reader(s2);
            List<int> orderlist = new List<int>();

            while (dr.Read())
            {
                orderlist.Add(Convert.ToInt32(dr["order_id"]));
            }
            dr.Close();

            if (orderlist.Count == 0)
            {
                Label8.Text = "No pending orders found";
                return;
            }

            // Stock validation
            foreach (int oid in orderlist)
            {
                string s3 = "select pro_id from order_table where order_id=" + oid +
                            " and user_id=" + userid + " and bill_id=" + billid;

                int pid = Convert.ToInt32(db.fn_scalar(s3));

                string s4 = "select sum(quantity) from order_table where user_id=" + userid +
                            " and bill_id=" + billid + " and pro_id=" + pid +
                            " and order_status='pending'";

                int qty = Convert.ToInt32(db.fn_scalar(s4));

                string s5 = "select stock from product_table where product_id=" + pid;
                int stock = Convert.ToInt32(db.fn_scalar(s5));

                if (qty > stock)
                {
                    Label8.Text = "Insufficient Stock for Product ID: " + pid;
                    return;
                }
            }

            BankService.Service1Client ob = new BankService.Service1Client();

            string result = ob.balupdate(accno, amount);

            if (result == "success")
            {
                foreach (int oid in orderlist)
                {
                    string s3 = "select quantity from order_table where user_id=" + userid +
                                " and order_id=" + oid + " and bill_id=" + billid +
                                " and order_status='pending'";

                    int qty = Convert.ToInt32(db.fn_scalar(s3));

                    string s4 = "select pro_id from order_table where order_id=" + oid +
                                " and user_id=" + userid + " and bill_id=" + billid;

                    int pid = Convert.ToInt32(db.fn_scalar(s4));

                    string s5 = "select stock from product_table where product_id=" + pid;
                    int stock = Convert.ToInt32(db.fn_scalar(s5));

                    int balstock = stock - qty;

                    string up = "update product_table set stock=" + balstock +
                                " where product_id=" + pid;
                    db.fn_nonquery(up);

                    string up1 = "update order_table set order_status='paid' where user_id=" +
                                 userid + " and order_id=" + oid + " and bill_id=" + billid +
                                 " and order_status='pending'";

                    db.fn_nonquery(up1);
                }

                Response.Redirect("OrderSuccess.aspx");
            }
            else
            {
                Label8.Text = "Bank Service returned: " + result;
            }

            ob.Close();
        }
    }
}