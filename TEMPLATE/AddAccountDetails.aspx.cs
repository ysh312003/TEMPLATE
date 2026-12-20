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
    public partial class AddAccountDetails : System.Web.UI.Page
    {
        DBConnectionclass db = new DBConnectionclass();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            int userid = Convert.ToInt32(Session["userid"]);
            string check = "select count(*) from details_table where user_id=" + userid;
            int accountcount = Convert.ToInt32(db.fn_scalar(check));

            if (accountcount > 0)
            {
                Label4.Text = "Account details already exist.";
                Response.Redirect("OrderPage.aspx");
                return;
            }

            int balance;
            if (!int.TryParse(TextBox3.Text, out balance) || balance < 0)
            {
                Label4.Text = "Please enter a valid balance.";
                return;
            }

            string s = "insert into details_table(user_id,acc_no,ifsc_code,balance) " +
                "values(" + userid + ",'" + TextBox1.Text + "','" +
                TextBox2.Text + "'," + balance + ")";

            int i = db.fn_nonquery(s);

            if (i == 1)
            {
                Response.Redirect("OrderPage.aspx");
            }
        }
    }
}