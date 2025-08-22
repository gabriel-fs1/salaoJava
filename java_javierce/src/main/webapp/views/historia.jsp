<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String nomeUsuario = (String) session.getAttribute("nome");
    boolean logado = (nomeUsuario != null);
%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Javier Cabelo e EstÃ©tica</title>
    <!-- CSS do AdminLTE -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/admin-lte@3.2/dist/css/adminlte.min.css">
    <!-- Font Awesome Icons -->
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
            </li> --><% if (logado) { %>
            <li class="nav-item">
                <a href="agendamento.jsp" class="nav-link">Agendamento</a>
            </li>
            <% } else { %>
					<li class="nav-item">
						<a href="historia.jsp" class="nav-link">Agendamento</a>
					</li>
					<% } %>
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
        <!-- Sobre NÃ³s -->
        <section id="sobre-nos" class="py-5">
            <div class="container">
                <h1 class="text-center mb-4">Sobre Nós</h1>
                <p class="text-center">No <strong>Javier Cabelo & Estética</strong>, oferecemos uma experiência única e personalizada de beleza e bem-estar. Nossa equipe de profissionais altamente qualificados está pronta para atender todas as suas necessidades, desde cortes de cabelo até tratamentos estéticos. Estamos localizados em São Paulo, no coração da Vila Romana, e temos o compromisso de proporcionar um atendimento excepcional em um ambiente acolhedor e moderno.</p>
                
                <!-- História do Salão -->
                <h2 class="text-center mt-5 mb-4">Nossa História</h2>
                <div class="row align-items-center">
                    <div class="col-md-6">
                    <img src="../img/frentesalao1.jpg" class="img-fluid rounded" id="frentesalao" alt="História do Salão">
                    </div>
                    <div class="col-md-6">
                        <p>Fundado em 1996, o <strong>Javier Cabelo & Estética</strong> nasceu com a missão de oferecer serviços de beleza de alta qualidade em um ambiente acolhedor e sofisticado.</p>
                        <p>Somos um salão familiar unissex, dedicado a proporcionar aos nossos clientes uma experiência excepcional que vai além da estética, promovendo bem-estar e elevando a autoestima. </p>
                        <p>Ao longo dos anos, ampliamos nossa gama de serviços e conquistamos a confiança de um público que busca não apenas beleza, mas também cuidado personalizado e profissionalismo. Nosso compromisso é transformar cada visita ao salão em um momento único, onde os clientes se sintam valorizados e renovados.</p>
                    </div>
                </div>

                <!-- Fotos do Ambiente -->
                <h2 class="text-center mt-5 mb-4">Nosso Espaço</h2>
                <div class="row">
                    <div class="col-md-4">
                    <img src="../img/salao2.jpg" class="img-fluid rounded mb-3" alt="Ambiente 2">
                    </div>
                    <div class="col-md-4">
                    <img src="../img/salao4.jpg" class="img-fluid rounded mb-3" alt="Ambiente 3">
                    </div>
                    <div class="col-md-4">
                    <img src="../img/salao5.jpg" class="img-fluid rounded mb-3" alt="Ambiente 3">
                    </div>
                </div>

                <!-- Equipe de Profissionais -->
                <section class="staff" id="Staff">
                    <div class="staff-container">
                        <h2 class="text-center mt-5 mb-4" data-aos="fade-down" data-aos-duration="1400">Nossa Equipe</h2>
                        <p data-aos="fade-up" data-aos-duration="1400" data-aos-delay="300">
                            Com quase de 30 anos de experiência, nossa equipe é composta por profissionais apaixonados e atualizados com as últimas tendências e técnicas do mercado. Cada membro da nossa equipe traz consigo uma vasta experiência e um compromisso inabalável com a excelência.
                        </p>
                        <div class="staff-grid" data-aos="zoom-in" data-aos-duration="1400" data-aos-delay="400">
                            <div class="staff-member card">
                                <div class="staff-image">
                                    <img src="../img/janio-xavier.jpg" class="card-img-top img-card-prof" alt="Foto de Jânio">
                                    <div class="staff-overlay">
                                        <p>Cabeleireiro Especialista em Cortes e Colorimetria</p>
                                    </div>
                                </div>
                                <div class="staff-info card-body">
                                    <h5 class="card-title">Jânio</h5>
                                </div>
                            </div>
                            <div class="staff-member card">
                                <div class="staff-image">
                                    <img src="../img/divina.jpg" class="card-img-top img-card-prof" alt="Foto de Divina">
                                    <div class="staff-overlay">
                                        <p>Cabeleireira, Maquiadora, Designer de Sobrancelhas, Depiladora, Esteticista e  Massagista</p>
                                    </div>
                                </div>
                                <div class="staff-info card-body">
                                    <h5 class="card-title">Divina</h5>
                                </div>
                            </div>
                            <div class="staff-member card">
                                <div class="staff-image">
                                    <img src="../img/nath.jpg" class="card-img-top img-card-prof" alt="Foto de Nathalie">
                                    <div class="staff-overlay">
                                        <p>Cabeleireira, Maquiadora, Designer de Cílios e Sobrancelhas</p>
                                    </div>
                                </div>
                                <div class="staff-info card-body">
                                    <h5 class="card-title">Nathalie</h5>
                                </div>
                            </div>
                            <div class="staff-member card">
                                <div class="staff-image">
                                    <img src="../img/janinho.jpg" class="card-img-top img-card-prof" alt="Foto de Jânio">
                                    <div class="staff-overlay">
                                        <p>Barbeiro Especialista em Cortes Masculinos</p>
                                    </div>
                                </div>
                                <div class="staff-info card-body">
                                    <h5 class="card-title">Jânio</h5>
                                </div>
                            </div>
                            <div class="staff-member card">
                                <div class="staff-image">
                                    <img src="../img/manu.jpg" class="card-img-top img-card-prof" alt="Foto de Manuela">
                                    <div class="staff-overlay">
                                        <p>Cabeleireira e Maquiadora</p>
                                    </div>
                                </div>
                                <div class="staff-info card-body">
                                    <h5 class="card-title">Manuela</h5>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>
            </div>
        </section>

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
<div class="modal fade" id="loginModal" tabindex="-1" role="dialog" aria-labelledby="loginModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="loginModalLabel">Ãrea do Cliente</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <!-- FormulÃ¡rio de Login -->
                <form id="login-form">
                    <div class="form-group">
                        <label for="email-login">E-mail</label>
                        <input type="email" class="form-control" id="email-login" placeholder="Seu e-mail"
                            required>
                    </div>
                    <div class="form-group">
                        <label for="senha-login">Senha</label>
                        <input type="password" class="form-control" id="senha-login" placeholder="Sua senha"
                            required>
                    </div>
                    <button type="submit" class="btn btn-danger btn-block">Entrar</button>
                </form>
                <div class="text-center mt-3">
                    <a href="#" id="forgot-password">Esqueci minha senha</a><br>
                    <a href="cadastro.jsp">Quero me cadastrar</a>
                </div>
            </div>
        </div>
    </div>
</div>
    </div>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery.mask/1.14.16/jquery.mask.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/admin-lte@3.2/dist/js/adminlte.min.js"></script>
<script src="../js/script.js"></script>
</body>
</html>