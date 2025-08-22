<%@ page language="java" contentType="text/html; charset=UTF-8"
 pageEncoding="UTF-8"%>
<%
    Boolean isLoggedIn = (Boolean) request.getSession().getAttribute("login");
    if (isLoggedIn == null || !isLoggedIn) {
       response.sendRedirect("../index.jsp"); 
    }
%>
<%@ page import="java.util.List" %>
<%@ page import="dao.ServicoDAO" %>
<%@ page import="model.ServicoModel" %>
<!DOCTYPE html>
<html lang="pt-BR">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Javier Cabelo e Estética - Agendamento</title>
    <!-- CSS do AdminLTE -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/admin-lte@3.2/dist/css/adminlte.min.css">
    <!-- Font Awesome Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Pinyon+Script&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=DM+Serif+Text:ital@0;1&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="../css/styles.css">
</head>

<body class="hold-transition layout-top-nav">
    <div class="wrapper">
        <!-- Sua barra de navegação (NAV) continua aqui, sem alterações -->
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
                <a href="tel:+551136419604" class="phone-icon nav-item nav-link"><i class="fas fa-phone"></i></a>
                <a class="nav-item nav-link" href="https://wa.me/551138639629" target="_blank"><i class="fab fa-whatsapp" style="color: #25D366;"></i></a>
                <a class="nav-item nav-link" href="https://www.instagram.com/javiercabeloeestetica" target="_blank"><i class="fab fa-instagram" style="color: #E1306C;"></i></a>
                <% if (isLoggedIn) { %>
				   
				    <a class="nav-item nav-link" href="area-usuario.jsp">
				        <i class="fas fa-user-circle" style="color: #007bff;"></i>
				    </a>
				<% } else { %>
				    <a class="nav-item nav-link" href="#" data-toggle="modal" data-target="#loginModal">
				        <i class="fas fa-user-circle" style="color: #DCDCDC;"></i>
				    </a>
				<% } %>
                <button class="menu-toggle" aria-label="Menu">☰</button>
            </div>
        </nav>

        <header>
            <h1>Agende seu Horário</h1>
            <p>Siga os passos abaixo para garantir seu atendimento.</p>
        </header>

        <main class="booking-container">
            <section id="selection-step" class="booking-step">
                <h2>1. Escolha o Serviço e o Profissional</h2>

                
                <%
                    List<ServicoModel> listaServicos = null;
                    try {
                        ServicoDAO servicoDAO = new ServicoDAO();
                        listaServicos = servicoDAO.listarTodos();
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                %>
                
                <div class="form-group">
                    <label for="service-select">Serviço:</label>
                    <select id="service-select" name="servico">
                        <option value="" disabled selected>Selecione um serviço...</option>
                        
                        <% if (listaServicos != null) { %>
                            <% for (ServicoModel servico : listaServicos) { %>
                                
                                <option 
                                    value="<%= servico.getIdServico() %>" 
                                    data-price="<%= servico.getPreco() %>" 
                                    data-duration="<%= servico.getDuracaoMinutos() %>">
                                    <%= servico.getNome() %>
                                </option>
                            <% } %>
                        <% } %>
                    </select>
                    <div id="service-price-info" class="price-info"></div>
                </div>

                <div class="form-group">
                    <label for="professional-select">Profissional:</label>
                    <select id="professional-select" name="profissional">
                        
                        <option value="">Primeiro, escolha um serviço</option>
                    </select>
                </div>
            </section>

            <!-- O resto das suas sections (calendar-step, timeslot-step, etc.) continua igual -->
            <section id="calendar-step" class="booking-step" style="display: none;">
                <h2>2. Escolha a Data</h2>
                <div id="calendar-container">
                    <div class="calendar-header">
                        <button id="prev-month-btn">&lt;</button>
                        <h3 id="current-month-year">Junho 2025</h3>
                        <button id="next-month-btn">&gt;</button>
                    </div>
                    <div class="calendar-weekdays">
                        <div>Dom</div><div>Seg</div><div>Ter</div><div>Qua</div><div>Qui</div><div>Sex</div><div>Sáb</div>
                    </div>
                    <div id="calendar-days" class="calendar-grid"></div>
                </div>
            </section>

            <section id="timeslot-step" class="booking-step" style="display: none;">
                <h2>3. Escolha o Horário</h2>
                <p>Horários disponíveis para <strong id="selected-date-info"></strong>:</p>
                <div id="available-times" class="times-grid">
                    <p>Por favor, selecione uma data para ver os horários.</p>
                </div>
            </section>

            <section id="payment-step" class="booking-step" style="display: none;">
                <h2>4.Resumo</h2>
                
                
                <div id="booking-summary" class="summary-box">
                    <h3>Resumo do Agendamento</h3>
                    <p><strong>Serviço:</strong> <span id="summary-service"></span></p>
                    <p><strong>Profissional:</strong> <span id="summary-professional"></span></p>
                    <p><strong>Data:</strong> <span id="summary-date"></span></p>
                    <p><strong>Horário:</strong> <span id="summary-time"></span></p>
                    <p><strong>Valor Estimado:</strong> <span id="summary-price"></span></p>
                </div>
                <button type="button" id="confirm-button" class="cta-button" disabled>Confirmar Agendamento</button>
            </section>

        </main>
        
        <!-- Seu footer continua aqui, sem alterações -->
        <footer class="main-footer text-white py-4">
            <!-- ... conteúdo do footer ... -->
        </footer>

        <a href="https://wa.me/551138639629" target="_blank" class="whatsapp-button">
            <i class="fab fa-whatsapp"></i>
        </a>
    </div>

    <!-- SCRIPTS NO FINAL DO BODY -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery.mask/1.14.16/jquery.mask.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/admin-lte@3.2/dist/js/adminlte.min.js"></script>
    
    <!-- CORREÇÃO: Carregando APENAS o script.js que agora contém tudo -->
    <script src="../js/script.js"></script>
    <script src="../js/auth.js"></script>
</body>
</html>
