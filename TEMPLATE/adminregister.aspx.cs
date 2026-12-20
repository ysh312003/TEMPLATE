using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TEMPLATE
{
    public partial class adminregister : System.Web.UI.Page
    {
        DBConnectionclass db = new DBConnectionclass();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string sel = "select max(reg_id) from login1";
            string maxid = db.fn_scalar(sel);
            int reg_id = 0;
            if (maxid == "")
            {
                reg_id = 1;
            }
            else
            {
                int newregid = Convert.ToInt32(maxid);
                reg_id = newregid + 1;
            }
            string ins = "insert into admin1 values(" + reg_id + ",'" + TextBox1.Text + "','" + TextBox2.Text + "')";
            int i = db.fn_nonquery(ins);
            if (i == 1)
            {
                string inse = "insert into login1 values(" + reg_id + ",'" + TextBox3.Text + "','" + TextBox4.Text + "','admin','active')";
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
}