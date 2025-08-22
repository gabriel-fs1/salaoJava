
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.google.gson.Gson" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.Map" %>
<%
    // Bloco de segurança que você já tem
    String nomeUsuario = (String) session.getAttribute("nome");
	String emailUsuario = (String) session.getAttribute("email");
	Integer idNivel = (Integer) session.getAttribute("id_nivel");
	
    if (nomeUsuario == null) {
       response.sendRedirect("../index.jsp"); 
       return;
    }
    
   
%>
<!DOCTYPE html>
<html lang="pt-BR">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Perfil do Usuário - Javier Cabelo e Estética</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/admin-lte@3.2/dist/css/adminlte.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Pinyon+Script&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=DM+Serif+Text:ital@0;1&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons">
    
    <link rel="stylesheet" href="../css/styles.css"> 
 
</head>

<body class="hold-transition layout-top-nav">
    <div class="wrapper">
        <nav class="main-header navbar navbar-expand navbar-light navbar-white">
            <div class="container">
                <a href="../index.jsp" class="navbar-brand mr-auto">
                    <img src="../img/Logo 2.2.png" alt="Javier Cabelo & Estética" class="brand-image img-fluid">
                    <span class="brand-text font-weight-light">Javier</span>
                </a>
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item">
                        <a href="../index.jsp" class="nav-link">Home</a>
                    </li>
                    <li class="nav-item">
                        <a href="historia.jsp" class="nav-link">História</a>
                    </li>
                    <li class="nav-item">
                        <a href="agendamento.jsp" class="nav-link">Agendamento</a>
                    </li>
                    <li class="nav-item">
                        <a href="local.jsp" class="nav-link">Local</a>
                    </li>
                </ul>
                <a href="tel:+551136419604" class="phone-icon nav-item nav-link">
                    <i class="fas fa-phone"></i>
                </a>
                <a class="nav-item nav-link" href="https://wa.me/551138639629" target="_blank">
                    <i class="fab fa-whatsapp" style="color: #25D366;"></i>
                </a>
                <a class="nav-item nav-link" href="https://www.instagram.com/javiercabeloeestetica" target="_blank">
                    <i class="fab fa-instagram" style="color: #E1306C;"></i>
                </a>
               <a class="nav-item nav-link" href="area-usuario.jsp">
				    <i class="fas fa-user-circle" style="color: #007bff;"></i>
				</a>
                <button class="menu-toggle" aria-label="Menu">
                    ☰
                </button>
            </div>
        </nav>

         <div class="content-wrapper" id="content-agendamento" style="background-color: #f4f6f9;">
            <div class="container">
                <div id="profile-content-area" class="ficha-container">
                    <h2>Seus agendamentos:</h2>
                    <div class="table-responsive">
                        <table id="example" class="table table-striped table-bordered" style="width:100%">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Cliente</th>
                                    <th>Profissional</th>
                                    <th>Serviço</th>
                                    <th>Início</th>
                                    <th>Fim</th>
                                </tr>
                            </thead>
                        </table>
                    </div>
                    <h2>Cancelar Agendamento</h2>
                    <p>Clique no agendamento que deseja cancelar</p>
                    <form id="cadastro-form-agendamento">
				          <div class="form-group">
							<label for="id_agendamento">ID Agendamento:</label>
							<input type="number" class="form-control" id="id_agendamento" name="id_agendamento" readonly>
						  </div>
			     		  <button type="submit" class="btn btn-danger">Excluir</button>
			     	</form>
                
                
            </div>
        </div>
        </div>
        <footer class="main-footer text-white py-4">
            <div class="container">
                <div class="row">
                    <div class="col-md-4">
                        <h5>Trabalhe Conosco</h5>
                        <p>Envie seu currículo para:
                            <a href="mailto:trabalheconosco@javiercabelo.com"
                                class="link-f">trabalheconosco@javiercabelo.com</a>
                        </p>
                    </div>
                    <div class="col-md-4">
                        <h5>Contato</h5>
                        <p><a href="https://maps.app.goo.gl/CXz22Gm6DEB6EUWX8" class="link-f">
                                Rua Tito, 1725<br>
                                Vila Romana, São Paulo - SP<br>
                                05051-001<br>
                                Telefone: (11) 3641-9604</a>
                        </p>
                    </div>
                    <div class="col-md-4">
                        <h5>Receba Novidades</h5>
                        <form>
                            <div class="input-group">
                                <input type="email" class="form-control" placeholder="Seu e-mail">
                                <div class="input-group-append">
                                    <button class="btn btn-danger" type="submit">Enviar</button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
                <hr class="my-4">
                <p class="text-center">© 2025 Javier Cabelo & Estética. Todos os direitos reservados.</p>
            </div>
        </footer>

        <a href="https://wa.me/551138639629" target="_blank" class="whatsapp-button">
            <i class="fab fa-whatsapp"></i>
        </a>

    </div>

<script src="https://code.jquery.com/jquery-3.7.1.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery.mask/1.14.16/jquery.mask.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/admin-lte@3.2/dist/js/adminlte.min.js"></script>
<script src="https://cdn.datatables.net/2.0.8/js/dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/2.0.8/js/dataTables.bootstrap4.min.js"></script>
    
    <script src="../js/script.js"></script>
    
    <script>
    $(document).ready(function () {


     let ajaxUrl = '<%= request.getContextPath() %>/ReadAgendamentoController';


     if (ajaxUrl) {
  
    	 var tabela = new DataTable('#example', {
             ajax: {
                 url: ajaxUrl,
                 dataSrc: '' 
             },
             columns: [
                 { data: 'idAgendamento' },
                 { data: 'cliente.nome' },       
                 { data: 'profissional.nome' }, 
                 { data: 'servico.nome' },      
                 { data: 'dataHoraInicio' },
                 { data: 'dataHoraFim' }
             ],
             language: {
                 url: '//cdn.datatables.net/plug-ins/2.0.8/i18n/pt-BR.json'
             },
             responsive: true,
             paging: true,
             searching: true,
             info: true,
             lengthMenu: [[10, 25, 50, -1], [10, 25, 50, "Todos"]],
             autoWidth: false
         });
     }
     
     $('#example tbody').on('click', 'tr', function () {
		    var data = tabela.row(this).data();
		    console.log(data);

		   
		    $('#id_agendamento').val(data.idAgendamento);          

		});
     
     $("#cadastro-form-agendamento").submit(function(event) {
    	 event.preventDefault(); 
		 var formData = $(this).serialize();
    	 const id = $("#id_agendamento").val();
		    if (!id) {
		        alert("Selecione um agendamento para deletar.");
		        return;
		    }

		    if (confirm("Tem certeza que deseja deletar este agendamento?")) {
		        $.ajax({
		            type: 'POST',
		            url: '/java_javierce/DeleteAgendamentoController',
		            data: { idAgendamento: id },
		            success: function (response) {
		                
		                	$('#example').DataTable().ajax.reload();
		                    alert("Agendamento deletado com sucesso!");
		                    
		                
		            },
		            error: function () {
		                alert("Erro ao enviar a solicitação de deleção.");
		            }
		        });
		    }
		});
    	 
 	});
    </script>
</body>
</html>
