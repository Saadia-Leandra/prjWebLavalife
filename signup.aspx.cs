using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjWebLavalife
{
    public partial class signup : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                RemplirGenres();
                RemplirGroupeEthniques();
                RemplirRaison();

            }
        }

        private void RemplirRaison()
        {
            cboRaison.Items.Add(new ListItem("Select option", "0"));
            cboRaison.Items.Add(new ListItem("Love", "amour"));
            cboRaison.Items.Add(new ListItem("Friendship", "amitie"));
            cboRaison.Items.Add(new ListItem("Other", "autre"));
            cboGenderInterest.SelectedIndex = 0;
        }

        private void RemplirGroupeEthniques()
        {
            cboGroupEthnic.Items.Add(new ListItem("Select option", "0"));
            cboGroupEthnic.Items.Add(new ListItem("Caucasian", "caucasien"));
            cboGroupEthnic.Items.Add(new ListItem("African", "africain"));
            cboGroupEthnic.Items.Add(new ListItem("Asian", "asiatique"));
            cboGroupEthnic.Items.Add(new ListItem("Latino", "latino"));
            cboGroupEthnic.Items.Add(new ListItem("Mixed", "metisse"));
            cboGroupEthnic.Items.Add(new ListItem("Other", "autre"));
            cboGroupEthnic.SelectedIndex = 0;
        }

        private void RemplirGenres()
        {
            cboGenderInterest.Items.Add(new ListItem("Select option", "0"));
            cboGenderInterest.Items.Add(new ListItem("Man interested in Women", "hf"));
            cboGenderInterest.Items.Add(new ListItem("Woman interested in Men", "fh"));
            cboGenderInterest.Items.Add(new ListItem("Man interested in Men", "hh"));
            cboGenderInterest.Items.Add(new ListItem("Woman interested in Women", "ff"));
            cboGenderInterest.SelectedIndex = 0;
        }

        protected void btnSignup_Click(object sender, EventArgs e)
        {
            String firstnameSaisi = txtFirstName.Text.Trim();
            String lastnameSaisi = txtLastName.Text.Trim();
            String emailSaisi = txtEmail.Text.Trim();
            DateTime naisSaisi = Convert.ToDateTime(txtBirthday.Text);
            String mdpSaisi = txtPassword.Text.Trim();
            String groupeEthnique = cboGroupEthnic.SelectedValue;
            String raison= cboRaison.SelectedValue;
            String genre= cboGenderInterest.SelectedValue;

            String genreMembre = genre.Substring(0, 1);
            String genreInteret= genre.Substring(1, 1);

            SqlConnection myCon = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename =" + Server.MapPath("~\\App_Data\\lavalifeDB.mdf; Integrated Security = True"));
            myCon.Open();

            String sql = "SELECT Email FROM Membres WHERE Email=@email";

            SqlCommand myCmd = new SqlCommand(sql, myCon);
            myCmd.Parameters.AddWithValue("@email", emailSaisi);
            SqlDataReader myRder = myCmd.ExecuteReader();

            if (myRder.Read() == false)
            {
                myRder.Close();
                
                sql = "INSERT INTO Membres(Firstname, Lastname, Naissance, Email, Motpasse,Genre, GenreInterest, GroupeEthnique, Raison)" ;
                sql += "VALUES(@firstname, @lastname, @naiss, @email, @mdp, @genreMembre, @genreInteret, @ethnie, @raison)";
                SqlCommand myCmd2 = new SqlCommand(sql, myCon);
                myCmd2.Parameters.AddWithValue("@firstname", firstnameSaisi);
                myCmd2.Parameters.AddWithValue("@lastname", lastnameSaisi);
                myCmd2.Parameters.AddWithValue("@naiss", naisSaisi);
                myCmd2.Parameters.AddWithValue("@email", emailSaisi);
                myCmd2.Parameters.AddWithValue("@mdp", mdpSaisi);
                myCmd2.Parameters.AddWithValue("@genreMembre", genreMembre);
                myCmd2.Parameters.AddWithValue("@genreInteret", genreInteret);
                myCmd2.Parameters.AddWithValue("@ethnie", groupeEthnique);
                myCmd2.Parameters.AddWithValue("@raison", raison);
                myCmd2.ExecuteNonQuery();
                myCon.Close();
                Response.Redirect("login.aspx");
            }
            else
            { 
                myRder.Close();
                myCon.Close();
                lblErreur.Text = "Vous etes déja membre, Veuillez vous connecter.";
            }

        }
    }
    }
