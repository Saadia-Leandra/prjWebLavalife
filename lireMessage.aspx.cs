using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjWebLavalife
{
    public partial class lireMessage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            int idMessage = Convert.ToInt32(Request.QueryString["idEnvoye"]);
            string IdMembreConnecte = Session["MembreID"].ToString();

            SqlConnection myCon = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename =" + Server.MapPath("~\\App_Data\\lavalifeDB.mdf; Integrated Security = True"));
            myCon.Open();

            String sql = "SELECT Messages.*, Membres.Firstname, Membres.Email FROM Membres,Messages WHERE Membres.MembreID=Messages.Envoyeur AND Messages.MessageID=@num";

            SqlCommand myCmd = new SqlCommand(sql, myCon);
            myCmd.Parameters.AddWithValue("@num", idMessage);


            SqlDataReader myRder = myCmd.ExecuteReader();

            if (myRder.Read() == true)
            {
                lblExpediteur.Text = myRder["Firstname"].ToString() + " ( " + myRder["Email"].ToString() + " )";
                lblTitre.Text = myRder["Titre"].ToString();
                lblDate.Text = myRder["Date"].ToString();
                lblContenu.Text = myRder["Contenu"].ToString();
            }
            myRder.Close();


            
            sql = "UPDATE Messages SET Nouveau='False' WHERE Messages.MessageID=@num";

            SqlCommand myCmd2 = new SqlCommand(sql, myCon);
            myCmd2.Parameters.AddWithValue("@num", idMessage);
            myCmd2.ExecuteNonQuery();


            myCon.Close();
        }

        protected void btnRepondre_Click(object sender, EventArgs e)
        {
       
            if (Request.QueryString["idEnvoye"] != null)
            {
                int idMessage = Convert.ToInt32(Request.QueryString["idEnvoye"]);

           
                SqlConnection myCon = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename =" + Server.MapPath("~\\App_Data\\lavalifeDB.mdf; Integrated Security = True"));
                myCon.Open();

                String sql = "SELECT Envoyeur FROM Messages WHERE MessageID = @num";
                SqlCommand myCmd = new SqlCommand(sql, myCon);
                myCmd.Parameters.AddWithValue("@num", idMessage);

                SqlDataReader myRder = myCmd.ExecuteReader();

                if (myRder.Read() == true)
                {
                  
                    string expediteurId = myRder["Envoyeur"].ToString();
                    myRder.Close();
                    myCon.Close();

                   
                    Response.Redirect("composerMessage.aspx?destinataireId=" + expediteurId);
                }
                else
                {
                    myRder.Close();
                    myCon.Close();
                    Response.Redirect("composerMessage.aspx");
                }
            }
            else
            {
                Response.Redirect("composerMessage.aspx");
            }
        }
        

        protected void btnRetour_Click(object sender, EventArgs e)
        {
            Response.Redirect("accueil.aspx");
        }
    }
}