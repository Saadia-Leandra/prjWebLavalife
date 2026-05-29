using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjWebLavalife
{
    public partial class composerMessage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack == false)
            {
               
                ListItem el = new ListItem("-- Sélectionner un destinataire --", "0");
                cboDestinataires.Items.Add(el);
                el.Selected = true;

              
                SqlConnection myCon = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename =" + Server.MapPath("~\\App_Data\\lavalifeDB.mdf; Integrated Security = True"));
                myCon.Open();

                String sql = "SELECT MembreID, Firstname, Email FROM Membres WHERE MembreID != @id ORDER BY Firstname";

                SqlCommand myCmd = new SqlCommand(sql, myCon);
                myCmd.Parameters.AddWithValue("@id", Session["MembreID"].ToString());

                SqlDataReader myRder = myCmd.ExecuteReader();

                while (myRder.Read() == true)
                {
                    ListItem elmt = new ListItem();
                    elmt.Text = myRder["Firstname"].ToString() + " (" + myRder["Email"].ToString() + " )";
                    elmt.Value = myRder["MembreID"].ToString();
                    cboDestinataires.Items.Add(elmt);
                }

                myRder.Close();
                myCon.Close();

               
                if (Request.QueryString["destinataireId"] != null)
                {
                    string idDestinataire = Request.QueryString["destinataireId"];

                    
                    cboDestinataires.Enabled = false;

                   
                    foreach (ListItem item in cboDestinataires.Items)
                    {
                        if (item.Value == idDestinataire)
                        {
                            cboDestinataires.SelectedValue = idDestinataire;
                            break;
                        }
                    }
                }
               
                else
                {
                   
                    cboDestinataires.Enabled = true;
                }
            }
        }

        protected void btnEnvoyer_Click(object sender, EventArgs e)
        {
            string idEnvoyeur = Session["MembreID"].ToString();
            string titre = txtTitre.Text;
            string contenu = txtMessage.Text;
            string idReceveur = cboDestinataires.SelectedItem.Value;
            if (idReceveur == "0")
            {
                lblMessage.Text = "Veuillez sélectionner un destinataire dans la liste";
                return;
            }
            SqlConnection myCon = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename =" + Server.MapPath("~\\App_Data\\lavalifeDB.mdf; Integrated Security = True"));
            myCon.Open();

            String sql = "INSERT INTO Messages(Titre, Contenu, Envoyeur, Receveur, Date, Nouveau) VALUES(@titre, @contenu, @env, @rcv, @date, 'True')";

            SqlCommand myCmd = new SqlCommand(sql, myCon);
            myCmd.Parameters.AddWithValue("@titre", titre);
            myCmd.Parameters.AddWithValue("@contenu", contenu);
            myCmd.Parameters.AddWithValue("@env", idEnvoyeur);
            myCmd.Parameters.AddWithValue("@rcv", idReceveur);
            myCmd.Parameters.AddWithValue("@date", DateTime.Now);
            

            myCmd.ExecuteNonQuery();
            myCon.Close();

            Response.Redirect("accueil.aspx");
        }

        protected void btnAnnuler_Click(object sender, EventArgs e)
        {
            Response.Redirect("accueil.aspx");
        }
    }
}