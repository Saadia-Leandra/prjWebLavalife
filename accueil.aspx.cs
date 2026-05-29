using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjWebLavalife
{
    public partial class accueil : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                lblFirstName.Text = "@" + Session["PrenomMembre"] ;
                ChargerAvatar();
            }
        }

        private void ChargerAvatar()
        {
            SqlConnection myCon = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename =" + Server.MapPath("~\\App_Data\\lavalifeDB.mdf; Integrated Security = True"));
            myCon.Open();
            String sql = "SELECT Genre FROM Membres WHERE MembreID=@id";

            SqlCommand myCmd = new SqlCommand(sql, myCon);
            myCmd.Parameters.AddWithValue("@id", Session["MembreID"]);


            SqlDataReader myRder = myCmd.ExecuteReader();
            if (myRder.Read() == true)
            {
                String genre = myRder["Genre"].ToString();
                if (genre == "h")
                {
                    imgAvatar.ImageUrl = "~/images/avatars/avatar_homme.jpg";
                }
                else if(genre == "f")
                {
                    imgAvatar.ImageUrl = "~/images/avatars/avatar_femme1.jpg";
                }
            }
            myRder.Close();
            myCon.Close();
            }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("login.aspx");
        }
    }
}