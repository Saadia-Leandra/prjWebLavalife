using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjWebLavalife
{
    public partial class detailResultat : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                int idProfil = Convert.ToInt32(Request.QueryString["idEnvoye"]);

                SqlConnection myCon = new SqlConnection(
                    "Data Source=(LocalDB)\\MSSQLLocalDB;" +
                    "AttachDbFilename=" + Server.MapPath("~\\App_Data\\lavalifeDB.mdf") + ";" +
                    "Integrated Security=True");
                myCon.Open();

                string sql = @"SELECT 
                          Firstname, 
                          Lastname, 
                          Naissance,
                          Genre,
                          GenreInterest,
                          GroupeEthnique,
                          Raison,
                          Email,
                          DATEDIFF(YEAR, Naissance, GETDATE()) as Age
                          FROM Membres 
                          WHERE MembreID = @id";

                SqlCommand myCmd = new SqlCommand(sql, myCon);
                myCmd.Parameters.AddWithValue("@id", idProfil);

                SqlDataReader myRder = myCmd.ExecuteReader();

                if (myRder.Read())
                {
                    string genre = myRder["Genre"].ToString();
                    string genreInterest = myRder["GenreInterest"].ToString();

                    if (genre == "h")
                    {
                        imgAvatar.ImageUrl = "~/images/avatars/avatar_homme.jpg";
                        lblGenre.Text = "Homme";
                        
                    }
                    else
                    {
                        imgAvatar.ImageUrl = "~/images/avatars/avatar_femme1.jpg";
                        lblGenre.Text = "Femme";
                       
                    }

                    lblNomComplet.Text = myRder["Firstname"].ToString() + " " + myRder["Lastname"].ToString();
                    lblAge.Text = myRder["Age"].ToString() + " ans";
                    if (genreInterest == "h")
                    {
                        lblInteret.Text = "Homme";
                    }
                    else
                    {
                        lblInteret.Text = "Femme";
                    }

                        lblNaissance.Text = myRder["Naissance"].ToString().Substring(0,10);
                    lblEthnie.Text = myRder["GroupeEthnique"].ToString();
                    lblRaison.Text = myRder["Raison"].ToString();
                    lblEmail.Text = myRder["Email"].ToString();
                }
                else
                {
                    lblMessage.Text = "Profil non trouvé";
                }

                myRder.Close();
                myCon.Close();
            }
        }

        protected void btnRetour_Click(object sender, EventArgs e)
        {
            Response.Redirect("resultatRecherche.aspx");
        }

        protected void btnMessage_Click(object sender, EventArgs e)
        {
            int destinataireId = Convert.ToInt32(Request.QueryString["idEnvoye"]);
            Response.Redirect($"composerMessage.aspx?destinataireId={destinataireId}");
        }
    }
    }
