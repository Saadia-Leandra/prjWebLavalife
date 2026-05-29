using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjWebLavalife
{
    public partial class recherche : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) {
                RemplirGenres();
                RemplirGroupeEthniques();
                RemplirRaison();
                ChargerCriteresParDefaut();
            }
            
        }

        private void ChargerCriteresParDefaut()
        {
            SqlConnection myCon = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename =" + Server.MapPath("~\\App_Data\\lavalifeDB.mdf; Integrated Security = True"));
            myCon.Open();

            String sql = "SELECT Genre,GenreInterest,GroupeEthnique,Raison FROM Membres WHERE MembreID=@id";

            SqlCommand myCmd = new SqlCommand(sql, myCon);
            myCmd.Parameters.AddWithValue("@id", Session["MembreID"]);
            SqlDataReader myRder = myCmd.ExecuteReader();

            if (myRder.Read() == true)
            {
                string genre = myRder["Genre"].ToString();
             
                if(genre == "h")
                {
                    lblMonGenre.Text = "Homme";
                }
                else if(genre == "f")
                {
                    lblMonGenre.Text = "Femme";
                }
                lblEthnie.Text = myRder["GroupeEthnique"].ToString();
                lblRaison.Text = myRder["Raison"].ToString();
                
                string genreRecherche = myRder["GenreInterest"].ToString();
                if (genreRecherche == "h")
                {
                    lblGenreRecherche.Text = "Homme";
                }
                else if (genreRecherche == "f")
                {
                    lblGenreRecherche.Text = "Femme";
                }
            }
            }

        private void RemplirRaison()
        {
            cboRaison.Items.Add(new ListItem("Select option", "0"));
            cboRaison.Items.Add(new ListItem("Amour", "amour"));
            cboRaison.Items.Add(new ListItem("Amitie", "amitie"));
            cboRaison.Items.Add(new ListItem("Autre", "autre"));
            cboGenderInterest.SelectedIndex = 0;
        }

        private void RemplirGroupeEthniques()
        {
            cboGroupEthnic.Items.Add(new ListItem("Select option", "0"));
            cboGroupEthnic.Items.Add(new ListItem("Caucasien", "caucasien"));
            cboGroupEthnic.Items.Add(new ListItem("Africain", "africain"));
            cboGroupEthnic.Items.Add(new ListItem("Asiatique", "asiatique"));
            cboGroupEthnic.Items.Add(new ListItem("Latino", "latino"));
            cboGroupEthnic.Items.Add(new ListItem("Metisse", "metisse"));
            cboGroupEthnic.Items.Add(new ListItem("Autre", "autre"));
            cboGroupEthnic.SelectedIndex = 0;
        }

        private void RemplirGenres()
        {
            cboGenderInterest.Items.Add(new ListItem("Select option", "0"));
            cboGenderInterest.Items.Add(new ListItem("Homme cherchant une Femme", "hf"));
            cboGenderInterest.Items.Add(new ListItem("Femme cherchant un Homme", "fh"));
            cboGenderInterest.Items.Add(new ListItem("Homme cherchant un Homme", "hh"));
            cboGenderInterest.Items.Add(new ListItem("Femme cherchant une Femme", "ff"));
            cboGenderInterest.SelectedIndex = 0;
        }

        protected void btnAccueil_Click(object sender, EventArgs e)
        {
            Response.Redirect("accueil.aspx");
        }

        protected void btnRechercher_Click(object sender, EventArgs e)
        {
          
            if (cboGenderInterest.SelectedValue == "0" ||
                cboRaison.SelectedValue == "0" ||
                txtAgeMin.Text.Trim() == "" ||
                txtAgeMax.Text.Trim() == "")
            {
                lblMessage.Text = "Veuillez remplir tous les champs";
                 return;
            }

            string genreSelect = cboGenderInterest.SelectedValue;
            string genreRecherche = genreSelect.Substring(1,1);
            string ethnie = cboGroupEthnic.SelectedValue;
            string raison=cboRaison.SelectedValue;
            string ageMinStr = txtAgeMin.Text.Trim();
            string ageMaxStr = txtAgeMax.Text.Trim();
            int ageMin=18;
            int ageMax=100;

            if (ageMinStr == "" || ageMaxStr == "")
            {
                lblMessage.Text = "Veuillez préciser l'age minimal et l'age maximal";
            }
            else
            {
                 ageMin = Convert.ToInt32(ageMinStr);
                 ageMax = Convert.ToInt32(ageMaxStr);
            }

               
            if(ageMin==0 || ageMin < 18)
            {
                ageMin = 18;
            }
            else if(ageMax==0 || ageMax < 18)
            {
                ageMax = 100;
            }
            else if (ageMax == ageMin)
            {
                lblMessage.Text = "Age maximal doit etre différent de l'age minimal";
            }
            else if (ageMin > ageMax)
            {
                lblMessage.Text = "Age minimal ne peut pas etre superieur a l'age maximal";
            }


                Session["RechercheGenre"] = genreRecherche;
            Session["Ethnie"] = ethnie;
            Session["Raison"] = raison;
            Session["AgeMin"] = ageMin;
            Session["AgeMax"] = ageMax;

            Response.Redirect("resultatRecherche.aspx");
        }
    }
}