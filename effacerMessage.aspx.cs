using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjWebLavalife
{
    public partial class effacerMessage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            int idMessage = Convert.ToInt32(Request.QueryString["idEnvoye"]);


            SqlConnection myCon = new SqlConnection("Data Source = (LocalDB)\\MSSQLLocalDB; AttachDbFilename =" + Server.MapPath("~\\App_Data\\lavalifeDB.mdf; Integrated Security = True"));
            myCon.Open();

            
            String sql = "DELETE FROM Messages WHERE MessageID=@num";

            SqlCommand myCmd2 = new SqlCommand(sql, myCon);
            myCmd2.Parameters.AddWithValue("@num", idMessage);
            myCmd2.ExecuteNonQuery();


            myCon.Close();
            Response.Redirect("accueil.aspx");
        }
    }
}