using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace prjLAVALIFE
{
    public partial class login : System.Web.UI.Page
    {
        // variables globales 
        static DataSet setLavalife;
        static SqlDataAdapter adpMembres;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack == false) // executer une seule fois lors du premier chargement
            {
                // chargement des donnees dans le dataset
                setLavalife = OuvrirDataset();
            }
        }

        private DataSet OuvrirDataset()
        {
            DataSet mySet = new DataSet();

            // connexion à la base de donnees locale 
            string conString = "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=" + Server.MapPath("~/App_Data/lavalifeDB.mdf") + ";Integrated Security=True";
            SqlConnection mycon = new SqlConnection(conString);
            mycon.Open();

            //  table membres 
            string sqlMembres = "SELECT MembreID, Nom, Email, MotDePasse, Genre, Ville FROM Membres";
            SqlCommand mycmd = new SqlCommand(sqlMembres, mycon);

            // creation du dataadapter et remplissage du dataset
            adpMembres = new SqlDataAdapter(mycmd);
            adpMembres.Fill(mySet, "Membres");

            // definition de la cle primaire sur MembreID
            DataColumn[] mesCles = new DataColumn[1];
            mesCles[0] = mySet.Tables["Membres"].Columns["MembreID"];
            mySet.Tables["Membres"].PrimaryKey = mesCles;

            // fermeture de la connexion
            mycon.Close();

            return mySet;
        }

        protected void btnLogIn_Click(object sender, EventArgs e)
        {
            // verification des champs vides
            if (string.IsNullOrEmpty(txtEmail.Text.Trim()) || string.IsNullOrEmpty(txtPassword.Text.Trim()))
            {
                lblErreur.Text = "Veuillez remplir tous les champs.";
                return;
            }

            bool trouve = false;

            // parcours des lignes de la table membres dans le dataset 
            foreach (DataRow myRow in setLavalife.Tables["Membres"].Rows)
            {
                if (myRow.RowState != DataRowState.Deleted)
                {
                    // comparaison de l'email  et du mot de passe
                    if (myRow["Email"].ToString().ToLower() == txtEmail.Text.Trim().ToLower() &&
                        myRow["MotDePasse"].ToString() == txtPassword.Text.Trim())
                    {
                        // sauvegarde des informations du membre connecte en session
                        Session["MembreID"] = myRow["MembreID"].ToString();
                        Session["Nom"] = myRow["Nom"].ToString();
                        Session["Genre"] = myRow["Genre"].ToString();
                        Session["Ville"] = myRow["Ville"].ToString();
                        Session["MonDataSet"] = setLavalife;

                        trouve = true;
                        break;
                    }
                }
            }

            if (trouve == true)
            {
                // vers la page des membres apres connexion reussie
                Response.Redirect("membres.aspx");
            }
            else
            {
                lblErreur.Text = "Email ou mot de passe invalide.";
            }
        }
    }
}