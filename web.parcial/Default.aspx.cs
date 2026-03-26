using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace web.parcial
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Solo la primera vez (no en cada PostBack)
            if (!IsPostBack)
            {
                // Lee el parámetro "mensaje" desde la URL: ?mensaje=...
                string mensaje = Request.QueryString["mensaje"];

                // Si viene algún texto, lo mostramos en el Label
             
            }
        }

        protected void btnHola_Click(object sender, EventArgs e)
        {
            lblMensaje.Text = "BIENVENIDOS A JOSFITNESS";
        }

        

         protected void btnMostrar_Click(object sender, EventArgs e)
        {
            // Lee el texto del TextBox y lo muestra en el Label     lblNombre.Text = "Nombre ingresado: " + txtNombre.Text; 
        }
        protected void btnCarrera_Click(object sender, EventArgs e)
        {
            lblCarrera.Text = "GÉNERO SELECCIONADO: " + ddlCarrera.SelectedItem.Text;
        }

        protected void btnResp_Click(object sender, EventArgs e)
        {
            if (rbSi.Checked)
            {
                lblResp.Text = "Elegiste Sí";
            }
            else if (rbNo.Checked)
            {
                lblResp.Text = "Elegiste No";
            }
            else
            {
                lblResp.Text = "No elegiste ninguna opción";
            }


        }

        protected void btnTurno_Click(object sender, EventArgs e)
        {
            if (rblTurno.SelectedItem != null)
            {
                lblTurno.Text = "Turno seleccionado: " + rblTurno.SelectedItem.Text;
            }
            else
            {
                lblTurno.Text = "No seleccionaste turno.";
            }
        } 
         protected void btnNews_Click(object sender, EventArgs e)
        {
            lblNews.Text = chkNews.Checked
                ? "Preferencia: Sí, desea recibir notificaciones."
                : "Preferencia: No desea recibir notificaciones.";
        }
        protected void btnInter_Click(object sender, EventArgs e)
        {
            lblInter.Text = "Intereses seleccionados: ";

            foreach (ListItem item in cblInteres.Items)
            {
                if (item.Selected)
                {
                    lblInter.Text += item.Text + " ";
                }
            }
        }

        protected void lstCursos_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void cblInteres_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}