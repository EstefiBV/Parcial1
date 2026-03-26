<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="web.parcial._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

  <main>
      <section class="u2-hero row" aria-labelledby="u2Title">
          <div class="col-md-8">
              <h1 id="u2Title" class="u2-title">JOSFITNESS: ESTILO DE VIDA FITNESS.</h1>
              <p class="u2-lead">En esta página encontraras todo lo que necesitas para tener una vida saludable.</p>
              <p class="u2-highlight">DISCIPLINA Y CONSTANCIA: ENTRENA INCLUSO CUANDO NO TENGAS GANAS.</p>
          </div>

          <div class="col-md-4 u2-hero-image-container">
              <img src="Content/img/gym3.png" alt="Ilustraciónde un sitio web estable" class="u2-image" />
          </div>

      </section> 

      <section class="row u2-section">
            <div class="col-md-6">
                <div = "u2-card">
                    <h2 class="u2-card-title">ENTONCES, ¿QUIERES ENTRENAR?</h2>
                    <p>Cada repetición que haces hoy es un paso más lejos de la persona que ya no quieres ser.</p>

                    <asp:Label ID="lblMensaje" runat="server" Text="BIENVENIDOS" CssClass="u2-label">
                    </asp:Label>
                    <br />
                    <asp:Button ID="btnHola" runat="server" Text="Saludar" OnClick="btnHola_Click" CssClass="u2-btn" />
                    <br />
                    <br />
                    <br />
                    <asp:Label ID="lblResultado" runat="server" CssClass="u2-label-info">
                    </asp:Label>

                </div>
            </div>
           <section />

          <!-- COLUMNA DERECHA -->
       <section>
           <div class="col-md-6">
               <div class="u2-card">
                   <h2 class="u2-card-title">TU SALUD SÍ NOS IMPORTA.</h2>

                  <p>
                      En <strong>Josfitness</strong> contamos con los mejores entrenadores, para que tu vida saludable sea más fácil. 
                        <strong></strong>
                  </p>

                  <p>
                      La <strong>disciplina</strong> es la clave del éxito.
                         <code></code>.
                  </p>

                  <br />
                  <br />
                  </section> 

                  <!-- BLOQUE 4: FORMULARIO BÁSICO (NOMBRE) -->
                  <section class="row u2-section">
                      <div class="col-md-6">
                          <div class="u2-card">
                              <h2 class="u2-card-title">FORMULARIO DE INSCRIPCIÓN</h2>
                              <p>INGRESE SU NOMBRE COMPLETO, POR FAVOR.</p>

                              <!-- TextBox donde el usuario escribe su nombre -->
                              <asp:TextBox ID="txtNombre" runat="server" CssClass="u2-input" placeholder="INGRESE TU NOMBRE"> 
                              </asp:TextBox>

                              <!-- Botón que copiará el texto del TextBox al Label -->
                              <asp:Button ID="btnMostrar" runat="server"
                                  Text="Mostrar"
                                  OnClick="btnMostrar_Click"
                                  CssClass="u2-btn" />
                              <br />
                              <br />
                              <section />
                              <!-- Label donde se mostrará el nombre ingresado -->
                              <asp:Label ID="lblNombre" runat="server"
                                  CssClass="u2-label-info"> 
                              </asp:Label>
                              <br />
                          </div>
                          <section class="row u2-section">
                              <div class="col-md-6">
                                  <div class="u2-card">
                                      <p class="u2-card-title">INGRESE SU NÚMERO DE CÉDULA.</p>

                                      <!-- TextBox donde el usuario escribe su nombre -->
                                      <asp:TextBox ID="TextBox1" runat="server" CssClass="u2-input" placeholder="INGRESE SU NÚMERO DE CEDULA."> 
                                      </asp:TextBox>

                                      <!-- Botón que copiará el texto del TextBox al Label -->
                                      <asp:Button ID="Button1" runat="server"
                                          Text="Mostrar"
                                          OnClick="btnMostrar_Click"
                                          CssClass="u2-btn" />
                                      <br />
                                      <br />

                                      <!-- Label donde se mostrará el nombre ingresado -->
                                      <asp:Label ID="Label1" runat="server"
                                          CssClass="u2-label-info"> 
                                      </asp:Label>
                                  </div>
                              </div>
                              <!-- Columna derecha: explicación visual -->
                              <div class="col-md-6">
                                  <div class="u2-card">
                                      <h2 class="u2-card-title">Vista general del formulario</h2>
                                      <p>
                                          Este tipo de formulario es la base para login, registro, búsqueda y carga de datos. 
                                      </p>

                                      <!-- Imagen con ilustración de controles web -->
                                      <img src="Content/img/gym2.png" alt="Controles Web Forms básicos" class="u2-image" />
                                  </div>
                              </div>
                          </section>
                          <section class="row u2-section">
                              <div class="col-md-6">
                                  <div class="u2-card">
                                      <h2 class="u2-card-title">TIPOS DE EJERCICIOS.</h2>
                                      <p>SELECCIONA EL EJERCICIO DE TU PREFERENCIA, ORGANIZADO POR GRUPO MUSCULAR.</p>

                                      <!-- LISTBOX con varias opciones de curso -->
                                      <asp:ListBox ID="lstCursos" runat="server"
                                          SelectionMode="Multiple"
                                          CssClass="u2-list" OnSelectedIndexChanged="lstCursos_SelectedIndexChanged" Width="678px">
                                          <asp:ListItem>PIERNAS</asp:ListItem>
                                          <asp:ListItem>ESPALDA</asp:ListItem>
                                          <asp:ListItem>BRAZO</asp:ListItem>
                                          <asp:ListItem>HOMBRO</asp:ListItem>


                                      </asp:ListBox>
                                      <br />

                                      <br />

                                      <!-- Label donde se listan los cursos seleccionados -->
                                      <asp:Label ID="lblejercicios" runat="server"
                                          CssClass="u2-label-info"> 
                                      </asp:Label>
                                  </div>
                              </div>
                          </section>

                          &nbsp;<section class="row u2-section">
                              <div class="col-md-6">
                                  <div class="u2-card">
                                      <h2 class="u2-card-title">MÉTODOS DE PAGO.</h2>
                                      <p>TÚ MÉTODO DE PAGO FAVORITO.</p>

                                      <!-- LISTBOX con varias opciones de curso -->
                                      <asp:ListBox ID="ListBox1" runat="server"
                                          SelectionMode="Multiple"
                                          CssClass="u2-list">
                                          <asp:ListItem>EFECTIVO.</asp:ListItem>
                                          <asp:ListItem>TARJETA.</asp:ListItem>
                                          <asp:ListItem>SINPE-MÓVIL.</asp:ListItem>
                                      </asp:ListBox>
                                      <br />

                                      <!-- Botón para ver qué cursos se seleccionaron -->
                                      <br />

                                      <!-- Label donde se listan los cursos seleccionados -->
                                      <asp:Label ID="Label2" runat="server"
                                          CssClass="u2-label-info"> 
                                      </asp:Label>
                                  </div>
                              </div>
                              <!-- Columna derecha: carrera y turno -->
                              <div class="col-md-6">
                                  <div class="u2-card">
                                      <h2 class="u2-card-title">GÉNERO.</h2>

                                      <!-- DROPDOWNLIST: selección de carrera -->
                                      <asp:DropDownList ID="ddlCarrera" runat="server"
                                          CssClass="u2-select">
                                          <asp:ListItem>MASCULINO</asp:ListItem>
                                          <asp:ListItem>FEMENINO</asp:ListItem>
                                      </asp:DropDownList>

                                      <asp:Button ID="btnCarrera" runat="server"
                                          Text="Ver género"
                                          OnClick="btnCarrera_Click"
                                          CssClass="u2-btn u2-btn-inline" />
                                      <br />
                                      <asp:Label ID="lblCarrera" runat="server"
                                          CssClass="u2-label-info"> 
                                      </asp:Label>

                                      <hr />

                                      <!-- RADIOBUTTON: Sí / No -->
                                      <p><strong>¿ESTÁS LISTO PARA INICIAR ESTA AVENTURA?:</strong></p>
                                      <asp:RadioButton ID="rbSi" runat="server" Text="Sí" GroupName="Resp" CssClass="u2-radio" />
                                      <asp:RadioButton ID="rbNo" runat="server" Text="No" GroupName="Resp" CssClass="u2-radio" />
                                      <br />
                                      <asp:Button
                                          ID="btnResp" runat="server"
                                          Text="Ver respuesta"
                                          OnClick="btnResp_Click"
                                          CssClass="u2-btn u2-btn-inline" />
                                      <br />
                                      <asp:Label ID="lblResp" runat="server"
                                          CssClass="u2-label-info"> 
                                      </asp:Label>

                                      <hr />

                                      <!-- RADIOBUTTONLIST: turno -->
                                      <p><strong>¿EN QUE TURNO PREFIERES ENTRENAR?:</strong></p>
                                      <asp:RadioButtonList ID="rblTurno" runat="server"
                                          CssClass="u2-radio-list">
                                          <asp:ListItem>Mañana</asp:ListItem>
                                          <asp:ListItem>Tarde</asp:ListItem>
                                      </asp:RadioButtonList>

                                      <asp:Button
                                          ID="btnTurno"
                                          runat="server"
                                          Text="Ver turno"
                                          OnClick="btnTurno_Click"
                                          CssClass="u2-btn u2-btn-inline" />
                                      <br />
                                      <asp:Label ID="lblTurno" runat="server"
                                          CssClass="u2-label-info"> 
                                      </asp:Label>
                                  </div>
                              </div>
                          </section>
                          <section class="row u2-section">
                              <div class="col-md-6">
                                  <div class="u2-card">
                                      <h2 class="u2-card-title">ACTIVACIÓN DE NOTIFICACIONES:</h2>

                                      <asp:CheckBox ID="chkNews" runat="server"
                                          Text="Deseo recibir notificaciones"
                                          CssClass="u2-checkbox" />

                                      <asp:Button ID="btnNews" runat="server"
                                          Text="Guardar preferencia"
                                          OnClick="btnNews_Click"
                                          CssClass="u2-btn u2-btn-inline" />
                                      <br />
                                      <br />

                                      <asp:Label ID="lblNews" runat="server"
                                          CssClass="u2-label-info"> 
                                      </asp:Label>
                                  </div>
                              </div>
                          </section>
                          <section class="row u2-section">
                              <div class="col-md-6">
                                  <div class="u2-card">
                                      <h2 class="u2-card-title">ACTIVACIÓN DE NOTIFICACIONES:</h2>

                                      <asp:CheckBox ID="CheckBox1" runat="server"
                                          Text="Deseo recibir notificaciones"
                                          CssClass="u2-checkbox" />

                                      <asp:Button ID="Button3" runat="server"
                                          Text="Guardar preferencia"
                                          OnClick="btnNews_Click"
                                          CssClass="u2-btn u2-btn-inline" />
                                      <br />
                                      <br />

                                      <asp:Label
                                          ID="Label3" runat="server"
                                          CssClass="u2-label-info"> 
                                      </asp:Label>
                                  </div>
                              </div>
                              <!-- Columna derecha: CheckBoxList de intereses -->
                              <div class="col-md-6">
                                  <div class="u2-card">
                                      <h2 class="u2-card-title">PREGUNTA CLAVE:</h2>
                                      <p>¿ESTÁS DE ACUERDO QUE EN NUESTRO GIMNASIO EXISTA MÚSICA AMBIENTE?</p>

                                      <asp:CheckBoxList ID="cblInteres" runat="server"
                                          CssClass="u2-checkbox-list" OnSelectedIndexChanged="cblInteres_SelectedIndexChanged">
                                          <asp:ListItem>SÍ</asp:ListItem>
                                          <asp:ListItem>NO</asp:ListItem>
                                      </asp:CheckBoxList>

                                      <asp:Button ID="btnInter" runat="server"
                                          Text="Ver intereses"
                                          OnClick="btnInter_Click"
                                          CssClass="u2-btn" />
                                      <br />
                                      <br />

                                      <asp:Label ID="lblInter" runat="server"
                                          CssClass="u2-label-info"> 
                                      </asp:Label>
                                  </div>
                                  </div>
                              </section>
                          <section class="row u2-section">
                              <div class="col-md-12">
                                  <div class="u2-card">
                                      &nbsp;<img src="Content/img/gym1.png" alt="Datos presentados de forma estable" class="u2-image u2-image-small" />
                                  </div>
                              </div>
                          </section>



                      </div>
                  </section>





              </div>
          </div>
      </section>

  </main>
    </section>
    </section>
</asp:Content>
