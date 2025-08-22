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
    <title>Javier Cabelo e Estética</title>
    <!-- CSS do AdminLTE -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/admin-lte@3.2/dist/css/adminlte.min.css">
    <!-- Font Awesome Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Pinyon+Script&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=DM+Serif+Text:ital@0;1&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="https://fonts.googleapis.com/icon?family=Material+Icons">
    <link rel="stylesheet" href="css/styles.css">
</head>

<body class="hold-transition layout-top-nav">
    <div class="wrapper">
        <nav class="main-header navbar navbar-expand navbar-light navbar-white">
            <div class="container">
                <a href="index.jsp" class="navbar-brand mr-auto">
                    <img src="img/Logo 2.2.png" alt="Javier Cabelo & EstÃ©tica" class="brand-image img-fluid">
                    <span class="brand-text font-weight-light">Javier</span>
                </a>
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item">
                        <a href="index.jsp" class="nav-link">Home</a>
                    </li>
                    <li class="nav-item">
                        <a href="views/historia.jsp" class="nav-link">História</a>
                    </li>
                    <!-- <li class="nav-item">
                        <a href="servicos.jsp" class="nav-link">ServiÃ§os</a>
                    </li> --><% if (logado) { %>
                    <li class="nav-item">
                        <a href="views/agendamento.jsp" class="nav-link">Agendamento</a>
                    </li>
					<% } else { %>
					<li class="nav-item">
						<a href="index.jsp" class="nav-link">Agendamento</a>
					</li>
					<% } %>
                    <!-- <li class="nav-item">
                        <a href="produtos.jsp" class="nav-link">Produtos</a>
                    </li> -->
                    <li class="nav-item">
                        <a href="views/local.jsp" class="nav-link">Local</a>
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
				   
				    <a class="nav-item nav-link" href="views/area-usuario.jsp">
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
        <div class="content">
            <div class="container animate bem-vindo">
                <h1>Bem-vindo ao Javier Cabelo e Estética!</h1>
                <p>Seu espaço de beleza e bem-estar</p>
            </div>
        </div>
        <div class="content">
            <div class="container">
                <div id="carouselExampleIndicators" class="carousel slide mt-4" data-ride="carousel">
                    <ol class="carousel-indicators">
                        <li data-target="#carouselExampleIndicators" data-slide-to="0" class="active"></li>
                        <li data-target="#carouselExampleIndicators" data-slide-to="1"></li>
                        <li data-target="#carouselExampleIndicators" data-slide-to="2"></li>
                    </ol>
                    <div class="carousel-inner">
                        <div class="carousel-item active">
                            <img src="img/diaa_dos_namorados.png" class="d-block w-100" alt="Promoção 1">
                        </div>
                        <div class="carousel-item">
                            <img src="img/dia-dos-namorados.png" class="d-block w-100" alt="Promoção 2">
                        </div>
                        <div class="carousel-item">
                            <img src="img/luzes-e-mechas.png" class="d-block w-100" alt="Promoção 3">
                            <div class="carousel-caption d-none d-md-block">
                                <h5>Luzes e Mechas</h5>
                                <p>Ilumine seu cabelo com técnicas modernas.</p>
                            </div>
                        </div>
                    </div>
                    <a class="carousel-control-prev" href="#carouselExampleIndicators" role="button" data-slide="prev">
                        <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                        <span class="sr-only">Anterior</span>
                    </a>
                    <a class="carousel-control-next" href="#carouselExampleIndicators" role="button" data-slide="next">
                        <span class="carousel-control-next-icon" aria-hidden="true"></span>
                        <span class="sr-only">Próximo</span>
                    </a>
                </div>
            </div>
        </div> 
        
         <section class="py-5">
            <h2 class="text-center mb-4">O Que Nossos Clientes Dizem</h2>
            <div class="row">
                <div class="col-md-4">
                    <div class="card depoimento">
                        <div class="card-body text-center">
                            <p>"Competência aliada à educação e cortesia."</p>
                            <footer class="blockquote-footer">Cliente no <a href="https://g.co/kgs/R3WA9Li"
                                    target="_blank">Google</a>
                            </footer>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card depoimento">
                        <div class="card-body text-center">
                            <p>"Melhor salão de beleza da região. Atendimento nota 10!!!"</p>
                            <footer class="blockquote-footer">Cliente no <a href="https://g.co/kgs/R3WA9Li"
                                    target="_blank">Google</a>
                            </footer>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card depoimento">
                        <div class="card-body text-center">
                            <p>"Excelentes profissionais!! Recomendo vivamente!!!"</p>
                            <footer class="blockquote-footer">Cliente no <a href="https://g.co/kgs/R3WA9Li"
                                    target="_blank">Google</a>
                            </footer>
                        </div>
                    </div>
                </div>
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
                        <h5 class="modal-title" id="loginModalLabel">Área do Cliente</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body" id="loginModalBody">
                        <!-- FormulÃ¡rio de Login -->
                        <form id="login-form">
                            <div class="form-group">
                                <label for="email-login">E-mail</label>
                                <input type="email" name="email" class="form-control" id="email-login" placeholder="Seu e-mail"
                                    required>
                            </div>
                            <div class="form-group">
                                <label for="senha-login">Senha</label>
                                <input type="password" name="senha" class="form-control" id="senha-login" placeholder="Sua senha"
                                    required>
                            </div>
                            <button type="submit" class="btn btn-danger btn-block">Entrar</button>
                        </form>
                        <div class="text-center mt-3">
                        <div id="msgLogin" style="color: red; display: none;"></div>
                            
                            <a href="views/cadastro.jsp">Quero me cadastrar</a>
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
    <script src="js/script.js"></script>
    <script src="js/auth.js"></script>
</body>
</html>