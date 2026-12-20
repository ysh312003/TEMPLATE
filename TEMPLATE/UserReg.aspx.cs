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
    public partial class UserReg : System.Web.UI.Page
    {
        DBConnectionclass db = new DBConnectionclass();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Label5.Visible = false;
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string ins = "insert into user_table (user_name,user_email,user_address,user_phoneno) values('" + TextBox1.Text + "','" + TextBox2.Text + "','" + TextBox3.Text + "','" + TextBox4.Text + "'); SELECT SCOPE_IDENTITY()";

            string userid = db.fn_scalar(ins);
            string inse = "insert into login1 (reg_id,username,password,log_type,status) values(" + userid + ",'" + TextBox5.Text + "','" + TextBox6.Text + "','user','active')";

            int j = db.fn_nonquery(inse);

            if (j == 1)
            {
                Label5.Text = "Registered Successfully";
                Label5.Visible = true;
            }
            else
            {
                Label5.Text = "Invalid Entry";
                Label5.Visible = true;
            }
        }
    }
}