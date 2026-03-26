<%@ Page Title="SmellStreet" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WebFormsParcail1._Default" %>
<%-- 
CORRECCIÓN #1:
- Esto DEBE empezar con <%@ Page ... %>
- Si falta <% o %>, ASP.NET no reconoce la directiva de página y da error al compilar.
- Aquí se conecta la vista (Default.aspx) con el code-behind (Default.aspx.cs)
  y con la clase WebFormsParcail1._Default.
--%>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
<%-- 
CORRECCIÓN #2:
- En WebForms con MasterPage, el contenido debe ir dentro de <asp:Content>
- ContentPlaceHolderID="MainContent" debe existir en tu Site.Master.
- runat="server" es obligatorio para que ASP.NET procese el contenido.
--%>

    <style type="text/css">
        .u2-image { height: 28px; }
        .u2-btn { }
    </style>
   <%-- 
    CORRECCIÓN #3:
    - El estilo se deja dentro del Content para aplicarse solo a esta página.
    - .u2-image: controla el alto de tus imágenes en esta pantalla.
    - .u2-btn: clase base para botones (si la usas en tu CSS global).
   --%>

    <main>
        <!--
        NOTA:
        - <main> es HTML semántico, ayuda a organizar la página.
        - No afecta WebForms, pero mejora la estructura.
        -->

        <!-- HERO -->
        <section class="u2-hero row" aria-labelledby="u2Title">
            <!--
            aria-labelledby mejora accesibilidad: indica que el título de esta sección es el h1 con id="u2Title".
            -->

            <div class="col-md-8">
                <h1 id="u2Title" class="u2-title">Perfumería SmellStreet</h1>
                <p class="u2-lead">
                    Somos una perfumería inspirada en los mejores olores del día a día.
                </p>
                <p class="u2-highlight">
                    Tema central: somos una tienda de perfumes árabes y de diseñador.
                </p>
            </div>

            <div class="col-md-4 u2-hero-image-container">
                <img src="Content/imagenes/perfumes foto.png"
                     alt="Imagen de perfumes"
                     class="u2-image" />
            </div>
     <%-- 
            CORRECCIÓN #4 (importante):
            - Estas imágenes son HTML, NO necesitan runat="server".
            - Solo revisa que la ruta exista EXACTAMENTE:
              Content/imagenes/perfumes foto.png
              (Mayúsculas/minúsculas y carpeta correcta importan mucho).
          --%>
        </section>

        <!-- EVENTOS + REQUEST / RESPONSE -->
        <section class="row u2-section">

            <!-- Eventos -->
            <div class="col-md-6">
                <div class="u2-card">
                    <h2 class="u2-card-title">Perfumes disponibles</h2>

                    <asp:Label ID="lblMensaje"
                        runat="server"
                        Text="Seleccione la preferencia de su fragancia"
                        CssClass="u2-label" />
                    <%--
                    CORRECCIÓN #5:
                    - ID="lblMensaje" debe existir porque en tu C# usas lblMensaje.Text
                    - runat="server" convierte este label en control de servidor para poder
                      cambiarlo desde btnHola_Click.
                 --%>

                    <br /><br />

                    <asp:Button ID="btnHola"
                        runat="server"
                        Text="Diseñador"
                        OnClick="btnHola_Click"
                        CssClass="u2-btn" />
                    <%--
                    CORRECCIÓN #6:
                    - ID="btnHola" calza con el método btnHola_Click del code-behind.
                    - OnClick debe estar igual que tu método: btnHola_Click
                    --%>

                    <br /><br />

                    <asp:Button ID="btnCalcular"
                        runat="server"
                        Text="Árabe"
                        OnClick="btnCalcular_Click"
                        CssClass="u2-btn" />
                    <%--
                    CORRECCIÓN #7:
                    - Este botón llama al método btnCalcular_Click del C#.
                    --%>

                    <br /><br />

                    <asp:Label ID="lblResultado"
                        runat="server"
                        CssClass="u2-label-info" />
                    <%--
                    CORRECCIÓN #8:
                    - lblResultado es usado en btnCalcular_Click (lblResultado.Text = ...)
                    - Debe existir sí o sí.
                    --%>
                </div>
            </div>

            <!-- Request / Response -->
            <div class="col-md-6">
                <div class="u2-card">
                    <h2 class="u2-card-title">Request / Response y QueryString</h2>

                    <p>
                        <strong>Request</strong>a la información que el navegador envía al servidor, como datos de formularios o parámetros en la URL.  
                        <strong>Response</strong> envía la respuesta del servidor al navegador.     
                    </p>

                    <p>
                        Un <strong>QueryString</strong> es información que viaja en la URL como pares
                        <code>clave=valor</code>.
                    </p>

                    <asp:Button ID="btnRedirect"
                        runat="server"
                        Text="Contactar soporte"
                        OnClick="btnRedirect_Click"
                        CssClass="u2-btn u2-btn-secondary" />
                    <%--
                    CORRECCIÓN #9:
                    - btnRedirect debe existir porque el C# llama Response.Redirect(...)
                    - OnClick debe calzar con btnRedirect_Click
                    --%>

                    <br /><br />

                    <asp:Label ID="lblMensajeQueryString"
                        runat="server"
                        CssClass="u2-label-info" />
                    <%--
                    CORRECCIÓN #10:
                    - En Page_Load tú haces: lblMensajeQueryString.Text = ...
                    - Por eso este Label debe existir y ser server control.
                    --%>

                    <p class="u2-note">
                        Ejemplo:
                        <code>Default.aspx?mensaje=Hola%20quiero%20ayuda</code>
                    </p>
                </div>
            </div>

        </section>

        <!-- FORMULARIO NOMBRE -->
        <section class="row u2-section">
            <div class="col-md-6">
                <div class="u2-card">
                    <h2 class="u2-card-title">Busca tu fragancia ideal</h2>

                    <asp:TextBox ID="txtNombre"
                        runat="server"
                        CssClass="u2-input"
                        Placeholder="Ingresa el nombre del perfume" />
                    <%--
                    CORRECCIÓN #11:
                    - En C# usas txtNombre.Text, entonces el TextBox debe llamarse txtNombre.
                    - Se cambió a Placeholder (correcto para sugerencia) en lugar de Text fijo.
                    --%>

                    <br /><br />

                    <asp:Button ID="btnMostrar"
                        runat="server"
                        Text="Buscar"
                        OnClick="btnMostrar_Click"
                        CssClass="u2-btn" />
                    <%--
                    CORRECCIÓN #12:
                    - btnMostrar llama a btnMostrar_Click, donde validas txtNombre.
                    --%>

                    <br /><br />

                    <asp:Label ID="lblNombre"
                        runat="server"
                        CssClass="u2-label-info" />
                    <%--
                    CORRECCIÓN #13:
                    - lblNombre se llena en btnMostrar_Click.
                    --%>
                </div>
            </div>

            <div class="col-md-6">
                <div class="u2-card">
                    <h2 class="u2-card-title">Vista del catálogo</h2>

                    <img src="Content/Imagenes/controles-web.png"
                         alt="Catálogo"
                         class="u2-image" />
                    <!--
                    NOTA:
                    - Ruta con Imagenes vs imagenes: asegúrate que la carpeta exista con ese nombre exacto.
                    -->
                </div>
            </div>
        </section>

        <!-- LISTBOX -->
        <section class="row u2-section">
            <div class="col-md-6">
                <div class="u2-card">
                    <h2 class="u2-card-title">Selección de perfumes</h2>

                    <asp:ListBox ID="lstCursos"
                        runat="server"
                        SelectionMode="Multiple"
                        CssClass="u2-list">
                        <%--
                        CORRECCIÓN #14:
                        - En C# recorres lstCursos.Items.
                        - Por eso debe ser ListBox server control con ese ID exacto.
                        --%>
                        <asp:ListItem>60 Ml</asp:ListItem>
                        <asp:ListItem>100 Ml</asp:ListItem>
                        <asp:ListItem>200 Ml</asp:ListItem>
                        <asp:ListItem>Decant (10 Ml)</asp:ListItem>
                    </asp:ListBox>

                    <br /><br />

                    <asp:Button ID="btnCursos"
                        runat="server"
                        Text="Presentaciones seleccionadas"
                        OnClick="btnCursos_Click"
                        CssClass="u2-btn" />
                    <%--
                    CORRECCIÓN #15:
                    - btnCursos_Click arma el texto de lblCursos.
                    --%>

                    <br /><br />

                    <asp:Label ID="lblCursos"
                        runat="server"
                        CssClass="u2-label-info" />
                    <%--
                    CORRECCIÓN #16:
                    - lblCursos se usa en btnCursos_Click, entonces debe existir.
                    --%>
                </div>
            </div>

            <!-- DROPDOWN + RADIOBUTTONS -->
            <div class="col-md-6">
                <div class="u2-card">
                    <h2 class="u2-card-title">Perfume seleccionado</h2>

                    <p><strong>Cantidad de Ml</strong></p>

                    <asp:DropDownList ID="ddlCarrera"
                        runat="server"
                        CssClass="u2-select">
                        <%--
                        CORRECCIÓN #17:
                        - En C# usas ddlCarrera.SelectedItem.Text
                        - Debe existir y tener ese ID exacto.
                        --%>
                        <asp:ListItem>60 Ml</asp:ListItem>
                        <asp:ListItem>100 Ml</asp:ListItem>
                        <asp:ListItem>200 Ml</asp:ListItem>
                    </asp:DropDownList>

                    <br /><br />

                    <asp:Button ID="btnCarrera"
                        runat="server"
                        Text="Ver Ml disponibles"
                        OnClick="btnCarrera_Click"
                        CssClass="u2-btn" />

                    <br /><br />

                    <asp:Label ID="lblCarrera"
                        runat="server"
                        CssClass="u2-label-info" />
                    <%--
                    CORRECCIÓN #18:
                    - lblCarrera se llena en btnCarrera_Click.
                    --%>

                    <hr />

                    <p><strong>¿Realizarás la compra?</strong></p>

                    <asp:RadioButton ID="rbSi" runat="server" Text="Sí" GroupName="Resp" />
                    <asp:RadioButton ID="rbNo" runat="server" Text="No" GroupName="Resp" />
                    <%--
                    CORRECCIÓN #19:
                    - GroupName="Resp" permite que solo uno pueda elegirse.
                    - En C# revisas rbSi.Checked y rbNo.Checked.
                    --%>

                    <br /><br />

                    <asp:Button ID="btnResp"
                        runat="server"
                        Text="Confirmar"
                        OnClick="btnResp_Click"
                        CssClass="u2-btn" />

                    <br /><br />

                    <asp:Label ID="lblResp"
                        runat="server"
                        CssClass="u2-label-info" />
                    <%--
                    CORRECCIÓN #20:
                    - lblResp se llena en btnResp_Click.
                    --%>

                    <hr />

                    <p><strong>Forma de entrega</strong></p>

                    <asp:RadioButtonList ID="rblTurno"
                        runat="server"
                        CssClass="u2-radio-list">
                        <%--
                        CORRECCIÓN #21:
                        - En C# revisas rblTurno.SelectedItem
                        - Por eso debe ser RadioButtonList con ese ID.
                        --%>
                        <asp:ListItem>En físico: retiro en tienda</asp:ListItem>
                        <asp:ListItem>Vía express o correo</asp:ListItem>
                    </asp:RadioButtonList>

                    <asp:Button ID="btnTurno"
                        runat="server"
                        Text="Confirmar entrega"
                        OnClick="btnTurno_Click"
                        CssClass="u2-btn" />

                    <br /><br />

                    <asp:Label ID="lblTurno"
                        runat="server"
                        CssClass="u2-label-info" />
                    <%--
                    CORRECCIÓN #22:
                    - lblTurno se llena en btnTurno_Click.
                    --%>
                </div>
            </div>
        </section>

        <!-- CHECKBOX + CHECKBOXLIST -->
        <section class="row u2-section">
            <div class="col-md-6">
                <div class="u2-card">
                    <h2 class="u2-card-title">Guardar datos de compra</h2>

                    <asp:CheckBox ID="chkNews"
                        runat="server"
                        Text="¿Desea guardar sus datos para una próxima compra?" />
                    <%--
                    CORRECCIÓN #23:
                    - En C# usas chkNews.Checked, entonces este CheckBox debe existir.
                    --%>

                    <br /><br />

                    <asp:Button ID="btnNews"
                        runat="server"
                        Text="Guardar datos"
                        OnClick="btnNews_Click"
                        CssClass="u2-btn u2-btn-inline" />

                    <br /><br />

                    <asp:Label ID="lblNews"
                        runat="server"
                        CssClass="u2-label-info" />
                    <%--
                    CORRECCIÓN #24:
                    - lblNews se llena en btnNews_Click.
                    --%>
                </div>
            </div>

            <div class="col-md-6">
                <div class="u2-card">
                    <h2 class="u2-card-title">Mis gustos de perfume</h2>

                    <asp:CheckBoxList ID="cblInteres"
                        runat="server"
                        CssClass="u2-checkbox-list">
                        <%--
                        CORRECCIÓN #25:
                        - En C# recorres cblInteres.Items.
                        - Por eso debe ser CheckBoxList con ese ID exacto.
                        --%>
                        <asp:ListItem>Fresco cálido para diario</asp:ListItem>
                        <asp:ListItem>Dulce y nocturno</asp:ListItem>
                        <asp:ListItem>Perfumería nicho</asp:ListItem>
                        <asp:ListItem>Variedad de gustos</asp:ListItem>
                    </asp:CheckBoxList>

                    <br />

                    <asp:Button ID="btnInter"
                        runat="server"
                        Text="Gustos seleccionados"
                        OnClick="btnInter_Click"
                        CssClass="u2-btn" />
                    <%--
                    CORRECCIÓN #26 (la más importante de tu versión anterior):
                    - Antes tenías un <asp:Button> duplicado y mal escrito, eso rompe el .aspx.
                    - Ahora queda 1 solo botón, bien cerrado y con OnClick correcto.
                    --%>

                    <br /><br />

                    <asp:Label ID="lblInter"
                        runat="server"
                        CssClass="u2-label-info" />
                    <%--
                    CORRECCIÓN #27:
                    - lblInter se llena en btnInter_Click.
                    --%>
                </div>
            </div>
        </section>

    </main>

</asp:Content>
