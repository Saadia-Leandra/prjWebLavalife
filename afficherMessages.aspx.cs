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
    public partial class afficherMessages : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {

                TableRow maligne = new TableRow();
                TableCell macellule = new TableCell();
                macellule.Text = "Expéditeur";
                maligne.Cells.Add(macellule);

                macellule = new TableCell();
                macellule.Text = "Titre du message";
                maligne.Cells.Add(macellule);

                macellule = new TableCell();
                macellule.Text = "Actions";
                maligne.Cells.Add(macellule);

                tabMessages.Rows.Add(maligne);

                SqlConnection myCon = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename =" + Server.MapPath("~\\App_Data\\lavalifeDB.mdf; Integrated Security = True"));
                myCon.Open();
                String sql = "SELECT Messages.MessageID, Membres.Firstname,Membres.Email, Messages.Titre, Messages.Nouveau FROM Membres,Messages WHERE Membres.MembreID=Messages.Envoyeur AND Messages.Receveur=@num";

                SqlCommand myCmd = new SqlCommand(sql, myCon);
                myCmd.Parameters.AddWithValue("@num", Session["MembreID"].ToString());

                
                int nbMsg = 0;

                SqlDataReader myRder = myCmd.ExecuteReader();
                while (myRder.Read() == true)
                {

                    maligne = new TableRow();
                   
                    macellule = new TableCell();
                    macellule.Text = myRder["Firstname"].ToString() + " ( " + myRder["Email"].ToString() + " )";
                    maligne.Cells.Add(macellule);

                   
                    macellule = new TableCell();
                    macellule.Text = myRder["Titre"].ToString();
                    maligne.Cells.Add(macellule);

                   
                    macellule = new TableCell();
                    int msgID = Convert.ToInt32(myRder["MessageID"]);
                    macellule.Text = "<a href='lireMessage.aspx?idEnvoye=" + msgID + "'> Lire </a> &nbsp;&nbsp;&nbsp;";
                    macellule.Text += "<a href='effacerMessage.aspx?idEnvoye=" + msgID + "'> Effacer </a>";
                    maligne.Cells.Add(macellule);

                    
                    if (myRder["Nouveau"].ToString() == "True")
                    {
                        maligne.BackColor = Color.Yellow;

                    }

                   
                    tabMessages.Rows.Add(maligne);

                    nbMsg++;
                }

                myRder.Close();
                myCon.Close();

                lblMessage.Text += "<br/>Vous avez " + nbMsg + " message(s) dans votre boite de réception.";



            }
        }

        protected void btnComposer_Click(object sender, EventArgs e)
        {
            Response.Redirect("composerMessage.aspx");
        }

        protected void btnAccueil_Click(object sender, EventArgs e)
        {
            Response.Redirect("accueil.aspx");
        }
    }
}