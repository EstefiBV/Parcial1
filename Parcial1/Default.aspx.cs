using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebFormsParcail1
{
    public partial class _Default : Page
    {
        protected global::System.Web.UI.WebControls.Label lblMensaje;



        protected global::System.Web.UI.WebControls.Label lblMensajeQueryString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Leer parámetro "mensaje" desde QueryString
                string mensaje = Request.QueryString["mensaje"];

                if (!string.IsNullOrEmpty(mensaje))
                {
                    lblMensajeQueryString.Text =
                        "Mensaje recibido por QueryString: " + mensaje;
                }
            }
        }

        // -------- EVENTOS BÁSICOS --------

        protected void btnHola_Click(object sender, EventArgs e)
        {
            lblMensaje.Text = "PERFUMES DISEÑADOR";
        }

        protected void btnCalcular_Click(object sender, EventArgs e)
        {
            lblResultado.Text = "PERFUMES ARABES.";
        }

        protected void btnMostrar_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtNombre.Text))
            {
                lblNombre.Text = "INGRESA EL NOMBRE DEL PERFUME.";
            }
            else
            {
                lblNombre.Text = "CLARO " + txtNombre.Text +
                                 ", ESTA DISPONIBLE.";
            }
        }

        // -------- LISTBOX CURSOS --------

        protected void btnCursos_Click(object sender, EventArgs e)
        {
            lblCursos.Text = "ESTA EN LAS SIGUIENTES PRESENTACIONES: ";
            bool seleccionado = false;

            foreach (ListItem item in lstCursos.Items)
            {
                if (item.Selected)
                {
                    lblCursos.Text += item.Text + " ";
                    seleccionado = true;
                }
            }

            if (!seleccionado)
                lblCursos.Text = "No seleccionaste ninguna presentacion.";
        }

        // -------- DROPDOWN OBJETIVO --------

        protected void btnCarrera_Click(object sender, EventArgs e)
        {
            if (ddlCarrera.SelectedItem != null)
            {
                lblCarrera.Text = "Los Ml disponibles de tu perfume son: " +
                                  ddlCarrera.SelectedItem.Text;
            }
        }

        // -------- RADIOBUTTON (Sí / No) --------

        protected void btnResp_Click(object sender, EventArgs e)
        {
            if (rbSi.Checked)
            {
                lblResp.Text =
                    "Excelente, gracias por confiar en nosotros.";
            }
            else if (rbNo.Checked)
            {
                lblResp.Text =
                    "Entendido ,ya sabes de todas formas estamos a tu orden";
            }
            else
            {
                lblResp.Text =
                    "No elegiste ninguna opción.";
            }
        }

        // -------- RADIOBUTTONLIST TURNO --------

        protected void btnTurno_Click(object sender, EventArgs e)
        {
            if (rblTurno.SelectedItem == null)
            {
                lblTurno.Text = "No seleccionaste la forma de tu entrega.";
            }
            else
            {
                lblTurno.Text =
                    "Prefieres tu entrega en: " +
                    rblTurno.SelectedItem.Text;
            }
        }

        // -------- CHECKBOX NOTICIAS --------

        protected void btnNews_Click(object sender, EventArgs e)
        {
            if (chkNews.Checked)
            {
                lblNews.Text =
                    "Se guardaran los datos de tus compras con nosotros.";
            }
            else
            {
                lblNews.Text =
                    "Entendido,no se guardaran tus datos de compra.";
            }
        }

        // -------- CHECKBOXLIST INTERESES --------

        protected void btnInter_Click(object sender, EventArgs e)
        {
            lblInter.Text = "Estos son tus gustos: ";
            bool seleccionado = false;

            foreach (ListItem item in cblInteres.Items)
            {
                if (item.Selected)
                {
                    lblInter.Text += item.Text + " ";
                    seleccionado = true;
                }
            }

            if (!seleccionado)
                lblInter.Text = "No seleccionaste gustos.";
        }

        // -------- REDIRECT --------

        protected void btnRedirect_Click(object sender, EventArgs e)
        {
            Response.Redirect("Contact.aspx?mensaje=Hola quiero ayuda del soporte");
        }
    }
}