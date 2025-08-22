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
        <h2 class="text-center mb-4">Cadastro de Profissional</h2>
        <form id="cadastro-form-prof">
          <div class="row">
            <div class="col-md-12">
              <div class="form-group">
                <label for="nome">Nome Completo</label>
                <input type="text" class="form-control" id="nome" name="nome" placeholder="Insira seu nome" required>
              </div>
            </div>
            <!-- <div class="col-md-6">
              <div class="form-group">
                <label for="sobrenome">Sobrenome</label>
                <input type="text" class="form-control" id="sobrenome" placeholder="Insira seu sobrenome" required>
              </div>
            </div> -->
          </div>
          <!-- <div class="form-group">
            <label for="apelido">Apelido</label>
            <input type="text" class="form-control" id="apelido" placeholder="Como quer que a gente te chame?" required>
          </div> -->
          <div class="row">
            <div class="col-md-6">
              <div class="form-group">
                <label for="data-nascimento">Data de Nascimento</label>
                <input type="date" name="dt_nasc" class="form-control" id="data-nascimento" required>
              </div>
            </div>
<!--            <div class="col-md-6">-->
<!--              <div class="form-group">-->
<!--                <label>GÃªnero</label>-->
<!--                <div class="genero">-->
<!--                  <div class="form-check form-check-inline">-->
<!--                    <input class="form-check-input" type="radio" name="genero" id="feminino" value="Feminino" required>-->
<!--                    <label class="form-check-label" for="feminino">Feminino</label>-->
<!--                  </div>-->
<!--                  <div class="form-check form-check-inline">-->
<!--                    <input class="form-check-input" type="radio" name="genero" id="masculino" value="Masculino" required>-->
<!--                    <label class="form-check-label" for="masculino">Masculino</label>-->
<!--                  </div>-->
<!--                   <div class="form-check">-->
<!--                    <input class="form-check-input" type="radio" name="genero" id="nbinario" value="NBinario" required>-->
<!--                    <label class="form-check-label" for="feminino">NÃ£o BinÃ¡rio</label>-->
<!--                  </div> -->
<!--                  <div class="form-check form-check-inline">-->
<!--                    <input class="form-check-input" type="radio" name="genero" id="ndizer" value="NDizer" required>-->
<!--                    <label class="form-check-label" for="feminino">Outro / Prefiro nÃ£o dizer</label>-->
<!--                  </div>-->
<!--                </div>-->
<!--              </div>-->
<!--            </div>-->
		
            <div class="col-md-6">
              <div class="form-group">
                <label for="telefone">Telefone</label>
                <input type="tel" class="form-control" id="telefone" name="telefone" placeholder="(XX) XXXXX-XXXX">
              </div>
            </div>
            
          
          </div>
          
          <!-- <div class="form-group">
            <label for="estado-civil">Estado Civil</label>
            <select class="form-control" id="estado-civil" required>
              <option value="">Selecione</option>
              <option value="Solteiro(a)">Solteiro(a)</option>
              <option value="Casado(a)">Casado(a)</option>
              <option value="Divorciado(a)">Divorciado(a)</option>
              <option value="ViÃºvo(a)">ViÃºvo(a)</option>
            </select>
          </div> -->
          
          <div class="form-group">
            <label for="email">E-mail</label>
            <input type="email" class="form-control" id="email" name="email" placeholder="Seu melhor e-mail" required>
          </div>
          <div class="form-group">
            <label for="senha">Senha</label>
            <div class="input-group">
              <input type="password" class="form-control" id="senha" name="senha" placeholder="Sua senha" required>
              <div class="input-group-append">
                <button type="button" class="btn btn-outline-secondary" id="toggle-senha">
                  <i class="fas fa-eye"></i>
                </button>
              </div>
            </div>
          </div>
          
          <div class="form-group">
                <label for="cpf">CPF</label>
                <input type="text" class="form-control" id="cpf" name="cpf" placeholder="Seu CPF" required>
            </div>
            <div class="form-group">
                <label for="cep">CEP</label>
                <input type="text" class="form-control" id="cep" name="cep" placeholder="00000-000" required>
            </div>
            <div class="form-group">
                <label for="endereco">Endereço</label>
                <input type="text" class="form-control" id="endereco" name="endereco" placeholder="endereco" required>
            </div>
            <div class="form-group">
                <label for="bairro">Bairro</label>
                <input type="text" class="form-control" id="bairro" name="bairro" placeholder="bairro" required>
            </div>
            <div class="form-group">
                <label for="cidade">Cidade</label>
                <input type="text" class="form-control" id="cidade" name="cidade" placeholder="cidade" required>
            </div>
            <div class="form-group">
                <label for="uf">UF</label>
                <input type="text" class="form-control" id="uf" name="uf" maxlength="2" placeholder="UF" required>
            </div>

			<div class="form-group">
				<label for="especialidade">Especialidades</label>
				<input type="text" class="form-control" id="especialidade" name="especialidade" placeholder="descrição das especialidades" required>
			</div>


  <button type="submit" class="btn btn-danger btn-block">Salvar</button>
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


<!-- 1. jQuery (APENAS UMA VERSÃO!) -->
  <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

  <!-- 2. Bootstrap (precisa do jQuery, então vem depois) -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.0/dist/js/bootstrap.bundle.min.js"></script>
  
  <!-- 3. Plugin jQuery Mask (precisa do jQuery) -->
  <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery.mask/1.14.16/jquery.mask.min.js"></script>
  
  <!-- 4. Outras bibliotecas -->
  <script src="https://cdn.jsdelivr.net/npm/admin-lte@3.2/dist/js/adminlte.min.js"></script>
  
  <!-- 5. Seus scripts personalizados (por último) -->
  <script src="../js/auth.js"></script>
  <script src="../js/script.js"></script>
  
  <script type="text/javascript">
  $(document).ready(function() {
	// Aplica a máscara ao campo CEP
	    $('#cep').mask('00000-000');

	    // Evento de "blur" (quando o usuário clica fora do campo)
	    $("#cep").blur(function() {
	        var cep = $(this).val().replace(/\D/g, ''); // Remove caracteres não numéricos

	        if (cep != "" && /^[0-9]{8}$/.test(cep)) {
	            // CEP tem valor e formato válidos
	            
	            // Mostra feedback para o usuário
	            $("#endereco").val("Buscando...");
	            $("#bairro").val("Buscando...");
	            $("#cidade").val("Buscando...");
	            $("#uf").val("...");

	            // Consulta a API ViaCEP
	            $.getJSON("https://viacep.com.br/ws/" + cep + "/json/?callback=?", function(dados) {
	                if (!("erro" in dados)) {
	                    // Sucesso: preenche os campos
	                    $("#endereco").val(dados.logradouro);
	                    $("#bairro").val(dados.bairro);
	                    $("#cidade").val(dados.localidade);
	                    $("#uf").val(dados.uf);
	                } else {
	                    // Erro: CEP não encontrado
	                    alert("CEP não encontrado.");
	                    $("#endereco, #bairro, #cidade, #uf").val(""); // Limpa os campos
	                }
	            });
	        } else if (cep != "") {
	            // CEP tem valor mas formato inválido
	            alert("Formato de CEP inválido.");
	        }
	    });
  })
  </script>
</body>
</html>