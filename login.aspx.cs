using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjWebLavalife
{
    public partial class login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            String email_saisi= txtEmail.Text.Trim();
            String mdp_saisi= txtPassword.Text.Trim();
            
            SqlConnection myCon = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename =" + Server.MapPath("~\\App_Data\\lavalifeDB.mdf; Integrated Security = True"));
            myCon.Open();
            String sql = "SELECT Firstname, MembreID FROM Membres WHERE Email=@email AND Motpasse=@mdp";

            SqlCommand myCmd = new SqlCommand(sql, myCon);
            myCmd.Parameters.AddWithValue("@email", email_saisi);
            myCmd.Parameters.AddWithValue("@mdp", mdp_saisi);

            SqlDataReader myRder = myCmd.ExecuteReader();
            if (myRder.Read() == true)
            {
                
                Session["PrenomMembre"] = myRder["Firstname"].ToString();
                Session["MembreID"] = myRder["MembreID"].ToString();
                
                myRder.Close();
                myCon.Close();
                Response.Redirect("accueil.aspx");

            }
            else
            {
                lblErreur.Text = " Email or Password incorrcet,Try again.\r\n";
                myRder.Close();
                myCon.Close();
            }

        }
    }
}