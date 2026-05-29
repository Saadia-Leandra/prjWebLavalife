using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjWebLavalife
{
    public partial class resultatRecherche : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int idMembre =Convert.ToInt32(Session["MembreID"].ToString());
                string genre = Session["RechercheGenre"].ToString();
 
                string raison = Session["Raison"].ToString();

                string ageMinStr = Session["AgeMin"].ToString();
                string ageMaxStr = Session["AgeMax"].ToString();

                int ageMin = Convert.ToInt32(ageMinStr);
                int ageMax = Convert.ToInt32(ageMaxStr);

                TableRow maligne = new TableRow();
                TableCell macellule = new TableCell();
                macellule.Text = "Avatar";
                maligne.Cells.Add(macellule);

                macellule = new TableCell();
                macellule.Text = "Prénom";
                maligne.Cells.Add(macellule);

                macellule = new TableCell();
                macellule.Text = "Age";
                maligne.Cells.Add(macellule);

                macellule = new TableCell();
                macellule.Text = "Genre";
                maligne.Cells.Add(macellule);

                

                macellule = new TableCell();
                macellule.Text = "Type de relation";
                maligne.Cells.Add(macellule);

                macellule = new TableCell();
                macellule.Text = " Actions";
                maligne.Cells.Add(macellule);

                tabResultats.Rows.Add(maligne);

                SqlConnection myCon = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename =" + Server.MapPath("~\\App_Data\\lavalifeDB.mdf; Integrated Security = True"));
                myCon.Open();
                String sql = "SELECT MembreID,Firstname,DATEDIFF(YEAR, Naissance, GETDATE()) as Age,Genre,Raison FROM Membres WHERE MembreID!=@id";
                    sql+= " AND Genre=@gender AND Raison=@raison AND DATEDIFF(YEAR, Naissance, GETDATE()) BETWEEN @ageMin AND @ageMax";
               
                SqlCommand myCmd = new SqlCommand(sql, myCon);
                myCmd.Parameters.AddWithValue("@id", idMembre);
                myCmd.Parameters.AddWithValue("@gender", genre);
                myCmd.Parameters.AddWithValue("@raison",raison);
                myCmd.Parameters.AddWithValue("@ageMin", ageMin);
                myCmd.Parameters.AddWithValue("@ageMax",ageMax);

                int nbProfiles = 0;
                SqlDataReader myRder = myCmd.ExecuteReader();
                while (myRder.Read() == true)
                {
                    maligne = new TableRow();

                    macellule = new TableCell();
                   
                    String genreMembre = myRder["Genre"].ToString();
                    string urlPhoto=genre;
                    if (genreMembre == "h")
                    {
                        urlPhoto = "avatar_homme.jpg";
                    }
                    else if (genreMembre == "f")
                    {
                        urlPhoto = "avatar_femme1.jpg";
                    }
                    macellule.Text = "<img src='images/avatars/" + urlPhoto +"' class='profile-img' alt='avatar'>";
                    maligne.Cells.Add(macellule);

                    macellule = new TableCell();
                    macellule.Text = myRder["Firstname"].ToString();
                    maligne.Cells.Add(macellule);

                    macellule = new TableCell();
                    macellule.Text = myRder["Age"].ToString() + "ans";
                    maligne.Cells.Add(macellule);

                    macellule = new TableCell();
                    if (genreMembre == "h")
                    {
                        macellule.Text = "Homme";
                    }
                    else if (genreMembre == "f")
                    {
                        macellule.Text = "Femme";
                    }
                    maligne.Cells.Add(macellule);

                    macellule = new TableCell();
                    macellule.Text = myRder["Raison"].ToString();
                    maligne.Cells.Add(macellule);
                    
                    macellule = new TableCell();
                    int idMembreTrouve = Convert.ToInt32(myRder["MembreID"]);
                    macellule.Text = "<a href='detailResultat.aspx?idEnvoye=" + idMembreTrouve + "'> voir profil </a> &nbsp;&nbsp;&nbsp;";
                    macellule.Text += "<a href='composerMessage.aspx?destinataireId=" + idMembreTrouve + "'> Message </a>";
                    maligne.Cells.Add(macellule);


                    tabResultats.Rows.Add(maligne);
                    nbProfiles++;

                    

                }
                myRder.Close();
                myCon.Close();

                lblMessage.Text = "<br/>Vous avez " + nbProfiles + " profil(s) interessant(s).";
            }
        }

        protected void btnRetour_Click(object sender, EventArgs e)
        {
            Response.Redirect("recherche.aspx");
        }
    }
}