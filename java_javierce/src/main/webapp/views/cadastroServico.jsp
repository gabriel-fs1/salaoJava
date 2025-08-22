<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
        <%
        String nomeUsuario = (String) session.getAttribute("nome");
        boolean logado = (nomeUsuario != null);
        if (!(request.getSession().getAttribute("id_nivel").equals(3))) {
    	response.sendRedirect("../index.jsp");
    } %>
    
<!DOCTYPE html>
<html lang="pt-br">
<head>
  <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Javier Cabelo e Estética</title>
    <!-- CSS do AdminLTE -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/admin-lte@3.2/dist/css/adminlte.min.css">
    <!-- Font Awesome Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Pinyon+Script&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=DM+Serif+Text:ital@0;1&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons">
        <link rel="stylesheet" href="https://cdn.datatables.net/2.3.2/css/dataTables.dataTables.css">
    <link rel="stylesheet" href="../css/styles.css">
</head>


<body class="hold-transition layout-top-nav">
  <div class="wrapper">
        <nav class="main-header navbar navbar-expand navbar-light navbar-white">
            <div class="container">
                <a href="../index.jsp" class="navbar-brand mr-auto">
                    <img src="../img/Logo 2.2.png" alt="Javier Cabelo & EstÃ©tica" class="brand-image img-fluid">
                    <span class="brand-text font-weight-light">Javier</span>
                </a>
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item">
                        <a href="../index.jsp" class="nav-link">Home</a>
                    </li>
                    <li class="nav-item">
                        <a href="historia.jsp" class="nav-link">História</a>
                    </li>
                    <!-- <li class="nav-item">
                        <a href="servicos.jsp" class="nav-link">ServiÃ§os</a>
                    </li> -->
                    <li class="nav-item">
                        <a href="agendamento.jsp" class="nav-link">Agendamento</a>
                    </li>
                    <!-- <li class="nav-item">
                        <a href="produtos.jsp" class="nav-link">Produtos</a>
                    </li> -->
                    <li class="nav-item">
                        <a href="local.jsp" class="nav-link">Local</a>
                    </li>
                </ul>
                <!-- Ãcone de chamada telefÃ´nica -->
                <a href="tel:+551136419604" class="phone-icon nav-item nav-link">
                    <i class="fas fa-phone"></i>
                </a>
                <!-- BotÃ£o WhatsApp -->
                <a class="nav-item nav-link" href="https://wa.me/551138639629" target="_blank">
                    <i class="fab fa-whatsapp" style="color: #25D366;"></i>
                </a>
                <!-- BotÃ£o Instagram -->
                <a class="nav-item nav-link" href="https://www.instagram.com/javiercabeloeestetica" target="_blank">
                    <i class="fab fa-instagram" style="color: #E1306C;"></i>
                </a>
               <% if (logado) { %>
				   
				    <a class="nav-item nav-link" href="area-usuario.jsp">
				        <i class="fas fa-user-circle" style="color: #007bff;"></i>
				    </a>
				<% } else { %>
				    <a class="nav-item nav-link" href="#" data-toggle="modal" data-target="#loginModal">
				        <i class="fas fa-user-circle" style="color: #DCDCDC;"></i>
				    </a>
				<% } %>
                <button class="menu-toggle" aria-label="Menu">
                    ☰
                </button>

            </div>
        </nav>
    <!-- Main Content -->
    
    <div class="content-wrapper" id="content-agendamento" style="background-color: #f4f6f9;">
            <div class="container">
                <div id="profile-content-area" class="ficha-container">
        </br>
        <h2 class="text-center mb-4">Cadastro de Serviços</h2>
        
        <div class="table-responsive">
					    <table id="example" class="display" style="width:100%">
				        <thead>
				            <tr>
				                <th>ID Serviço</th>
				                <th>Nome</th>
				                <th>Descrição</th>
				                <th>Duração(min)</th>
				                <th>Preço</th>
				            </tr>
				        </thead>
				    </table>
					</div>
        
        <form id="cadastro-form-servico">
          <div class="form-group">
			<label for="id_servico">ID Serviço:</label>
			<input type="number" class="form-control" id="id_servico" name="id_servico" readonly>
		  </div>
		  <div class="form-group">
			<label for="nome">Nome:</label>
			<input type="text" class="form-control" id="nome" name="nome" required>
		  </div>
		  <div class="form-group">
			<label for="descricao">Descrição:</label>
			<input type="text" class="form-control" id="descricao" name="descricao" required>
		  </div>
		  <div class="form-group">
			<label for="duracao_minutos">Duração em minutos:</label>
			<input type="number" class="form-control" id="duracao_minutos" name="duracao_minutos" required>
		  </div>
		  <div class="form-group">
			<label for="preco">Preço:</label>
			<input type="number" step="0.01" class="form-control" id="preco" name="preco" required>
		  </div>
		  <button type="submit" class="btn btn-primary" id="btn-cadastrar">Cadastrar</button>
		  <button type="button" class="btn btn-warning" id="btn-editar">Editar</button>
		  <button type="button" class="btn btn-danger" id="btn-deletar">Deletar</button>
		  
  
</form>
        </br>
        </div>
      </div>
    </div>
        <footer class="main-footer text-white py-4">
            <div class="container">
                <div class="row">
                    <div class="col-md-4">
                        <h5>Trabalhe Conosco</h5>
                        <p>Envie seu currículo para: 
                            <a href="mailto:trabalheconosco@javiercabelo.com" class="link-f">trabalheconosco@javiercabelo.com</a>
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
                <p class="text-center">&copy; 2025 Javier Cabelo & Estética. Todos os direitos reservados.</p>
            </div>
        </footer>

<!-- BotÃ£o WhatsApp Fixo -->
<a href="https://wa.me/551138639629" target="_blank" class="whatsapp-button">
    <i class="fab fa-whatsapp"></i>
</a>  
  </div>


  <script src="https://code.jquery.com/jquery-3.7.1.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery.mask/1.14.16/jquery.mask.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/admin-lte@3.2/dist/js/adminlte.min.js"></script>
<script src="https://cdn.datatables.net/2.3.2/js/dataTables.js"></script>
<script src="https://cdn.datatables.net/2.0.8/js/dataTables.bootstrap4.min.js"></script>

  <script src="../js/script.js"></script>
  <script type="text/javascript">
  $(document).ready(function() {
	  $("#cadastro-form-servico").submit(function(event) {
	        event.preventDefault();
	        var formData = $(this).serialize();
	        $.ajax({
	            type: 'POST',
	            url: '/java_javierce/ServicoController',
	            data: formData,
	            success: function(response) {
	                console.log("Resposta do servidor:", response);
	                
	                if (response.insert === true) {
	                    alert("Cadastro realizado com sucesso!"); 
	                    $('#example').DataTable().ajax.reload();
	                } else {
	                    alert("Erro ao realizar o cadastro.");
	                }
	            },
	            error: function() {
	                alert('Erro ao enviar o formulário de cadastro.');
	            }
	        });
	    });
	  
	  $("#btn-editar").click(function () {
		    var formData = $("#cadastro-form-servico").serialize();
		    $.ajax({
		        type: 'POST',
		        url: '/java_javierce/ServicoController?acao=editar',
		        data: formData,
		        success: function (response) {
		            if (response.update === true) {
		            	$('#example').DataTable().ajax.reload();
		                alert("Serviço editado com sucesso!");
		                
		            } else {
		                alert("Erro ao editar o serviço.");
		            }
		        },
		        error: function () {
		            alert("Erro ao enviar a solicitação de edição.");
		        }
		    });
		});

		// Botão Deletar
		$("#btn-deletar").click(function () {
		    const id = $("#id_servico").val();
		    if (!id) {
		        alert("Selecione um serviço para deletar.");
		        return;
		    }

		    if (confirm("Tem certeza que deseja deletar este serviço?")) {
		        $.ajax({
		            type: 'POST',
		            url: '/java_javierce/ServicoController?acao=deletar',
		            data: { id_servico: id },
		            success: function (response) {
		                if (response.delet === true) {
		                	$('#example').DataTable().ajax.reload();
		                    alert("Serviço deletado com sucesso!");
		                    
		                } else {
		                    alert("Erro ao deletar o serviço.");
		                }
		            },
		            error: function () {
		                alert("Erro ao enviar a solicitação de deleção.");
		            }
		        });
		    }
		});
	  
	  var tabela = new DataTable('#example', {
	        ajax: '<%= request.getContextPath() %>/ServicoController',
	        columns: [
	            { data: 'idServico' },
	            { data: 'nome' },       
	            { data: 'descricao' }, 
	            { data: 'duracaoMinutos' },      
	            { data: 'preco' },
	        ],
	        language: {
	            url: 'https://cdn.datatables.net/plug-ins/1.13.6/i18n/pt-BR.json'
	        },
	        responsive: true,
	        paging: true,
	        searching: true,
	        info: true,
	        lengthMenu: [[10, 25, 50, -1], [10, 25, 50, "Todos"]],
	        autoWidth: false,
	    });
	  
	  $('#example tbody').on('click', 'tr', function () {
		    var data = tabela.row(this).data();
		    console.log(data);

		    // Preenche os campos do formulário com os dados clicados
		    $('#id_servico').val(data.idServico);           // se você quiser usar o id, precisa ter esse campo no HTML
		    $('#nome').val(data.nome);
		    $('#descricao').val(data.descricao);
		    $('#duracao_minutos').val(data.duracaoMinutos);
		    $('#preco').val(data.preco);
		});
	  
	  
  })
  </script>
</body>
</html>