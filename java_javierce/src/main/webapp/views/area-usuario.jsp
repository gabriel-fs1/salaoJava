
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.google.gson.Gson" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.Map" %>
<%
    // Bloco de segurança que você já tem
    String nomeUsuario = (String) session.getAttribute("nome");
	String emailUsuario = (String) session.getAttribute("email");
	String telefoneUsuario = (String) session.getAttribute("telefone");
	Integer idNivel = (Integer) session.getAttribute("id_nivel");
	String especialidadeProfissional = (String) session.getAttribute("especialidade");
	String alergiasUsuario = (String) session.getAttribute("alergias");
	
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
    
    <style>
        .profile-container {
            max-width: 800px;
            margin: 2rem auto;
            padding: 2.5rem;
            background-color: #ffffff;
            border-radius: 8px;
            box-shadow: 0 4px_12px rgba(0, 0, 0, 0.1);
            color: #333; /* Cor de texto padrão para o container */
        }

        .profile-header {
            text-align: center;
            margin-bottom: 2rem;
        }

        .profile-header h1 {
            font-family: "DM Serif Text", serif;
            color: #350303;
            font-size: 2.5rem;
            margin: 0;
        }

        .profile-header p {
            font-size: 1.1rem;
            color: #6c757d;
        }
        
        .profile-details p {
            font-size: 1.1rem;
            padding: 0.5rem 0;
            border-bottom: 1px solid #eee;
        }

        .profile-details p strong {
            color: #350303;
        }

        .admin-section h2 {
            color: #350303;
            padding-bottom: 0.5rem;
            border-bottom: 2px solid #B77D00;
            margin-top: 2.5rem;
            margin-bottom: 1.5rem;
            font-size: 1.5rem;
            text-align: left; /* Alinha o título à esquerda */
        }

        .admin-buttons {
            display: flex;
            gap: 1rem;
            justify-content: center;
        }
        
        .admin-buttons .btn {
            background-color: #350303;
            color: #FFFFFF;
            font-weight: bold;
            flex-grow: 1; /* Faz os botões ocuparem espaço igual */
            padding: 0.8rem;
        }
        
        .admin-buttons .btn:hover {
            background-color: #6A0606;
            color: #B77D00;
        }
        
        #logout-button-container {
             text-align: center;
             margin-top: 2rem;
        }
        
    </style>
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

        <div class="content-wrapper" style="background-color: #f4f6f9;">
            <div class="container">
                
                <div id="profile-content-area"></div>
                
              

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
<script src="https://cdn.datatables.net/2.3.2/js/dataTables.js"></script>
    <script src="../js/script.js"></script>
    
    <script>
    $(document).ready(function () {

    	const USER_LEVEL = <%= idNivel %>
        // Seleciona a área onde o conteúdo do perfil será inserido
        const profileArea = $('#profile-content-area');

        // Cria a estrutura HTML base para o perfil
        let profileHtml = `
            <div class="profile-container">
                <div class="profile-header">
                    <h1><%= nomeUsuario %></h1>
                    <p>Bem-vindo(a) ao seu perfil!</p>
                </div>
                
                <div class="profile-details">
                    <p><strong>Email:</strong> <%= emailUsuario %></p>
                    
                    
                   
                `;
                
                switch (USER_LEVEL) {
                case 1:
                	profileHtml += ` <p><strong>Telefone:</strong> <%= telefoneUsuario %></p>`;
					profileHtml += ` <p><strong>Alergias:</strong> <%= alergiasUsuario %></p>`;
					profileHtml += `<div class="admin-buttons"><a href="agendamentos.jsp" class="btn">Agendamentos</a></div>`;
					
					break;
            case 2:
            	profileHtml += ` <p><strong>Telefone:</strong> <%= telefoneUsuario %></p>`;
                profileHtml += `<p><strong>Especialidades:</strong> <%= especialidadeProfissional %></p>`;
                profileHtml += `<div class="admin-buttons"><a href="agendamentos.jsp" class="btn">Agendamentos</a></div>`;
                
                break;
            case 3:
                profileHtml += `
                    </div> <div class="admin-section">
                        <h2>Painel do Administrador</h2>
                        <div class="admin-buttons">
                             <a href="cadastroServico.jsp" class="btn">Gestão de Serviços</a>
                             <a href="prof_servico.jsp" class="btn">Gestão de Atividades</a>
                             <a href="cadastroPro.jsp" class="btn">Cadastro de Profissionais</a>
                             <a href="agendamentos.jsp" class="btn">Todos os Agendamentos</a>
                        </div>
                    </div>`;
                break;
            default:
                profileHtml += `</div>`;
                break;
        }

       
        profileHtml += `
            <div id="logout-button-container">
                 <a href="../LoginController?acao=logout" class="btn btn-danger">
                    <i class="fas fa-sign-out-alt"></i> Sair
                 </a>
            </div>
        </div>`;
        
        
        
        profileArea.html(profileHtml);
        
    });
    </script>
</body>
</html>
