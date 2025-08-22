$(document).ready(function() {

    // --- LÓGICA DO FORMULÁRIO DE LOGIN ---
    $("#login-form").submit(function(event) {
        event.preventDefault();
        var formData = $(this).serialize();
        $.ajax({
            type: 'POST',
            url: '/java_javierce/LoginController',
            data: formData,
            success: function(response) {
                console.log("Resposta do servidor:", response);
                let data = JSON.parse(response);
                if (data.login === "true") {
                    if (data.idCliente || data.idProfissional || data.idAdministrador) {
                        window.location.href = "/java_javierce/views/area-usuario.jsp";
                    } else {
                        alert('Login bem-sucedido, mas não foi possível identificar seu tipo de perfil.');
                    }
                } else {
                    $("#msgLogin").css("color", "red").html("Usuário ou Senha incorretos!");
                    $("#msgLogin").show();
                }
            },
            error: function() {
                alert('Erro ao enviar o formulário de login.');
            }
        });
    });

    // --- LÓGICA DO FORMULÁRIO DE CADASTRO ---
    $("#cadastro-form").submit(function(event) {
        event.preventDefault();
        var formData = $(this).serialize();
        $.ajax({
            type: 'POST',
            url: '/java_javierce/UsuarioClienteController',
            data: formData,
            success: function(response) {
                console.log("Resposta do servidor:", response);
                let data = JSON.parse(response);
                if (data.insert === "true") {
                    alert("Cadastro realizado com sucesso!"); // Adiciona um feedback
                    window.location.href = "/java_javierce/index.jsp";
                } else {
                    alert("Erro ao realizar o cadastro.");
                }
            },
            error: function() {
                alert('Erro ao enviar o formulário de cadastro.');
            }
        });
    });

	$("#cadastro-form-prof").submit(function(event) {
	        event.preventDefault();
	        var formData = $(this).serialize();
	        $.ajax({
	            type: 'POST',
	            url: '/java_javierce/UsuarioProfissionalController',
	            data: formData,
	            success: function(response) {
	                console.log("Resposta do servidor:", response);
	                let data = JSON.parse(response);
	                if (data.insert === "true") {
	                    alert("Cadastro realizado com sucesso!"); 
						location.reload();
	                } else {
	                    alert("Erro ao realizar o cadastro.");
	                }
	            },
	            error: function() {
	                alert('Erro ao enviar o formulário de cadastro.');
	            }
	        });
	    });

		$("#cadastro-form-servico").submit(function(event) {
			        event.preventDefault();
			        var formData = $(this).serialize();
			        $.ajax({
			            type: 'POST',
			            url: '/java_javierce/ServicoController',
			            data: formData,
			            success: function(response) {
			                console.log("Resposta do servidor:", response);
			                let data = JSON.parse(response);
			                if (data.insert === "true") {
			                    alert("Cadastro realizado com sucesso!"); 
			                    window.location.href = "/java_javierce/index.jsp";
			                } else {
			                    alert("Erro ao realizar o cadastro.");
			                }
			            },
			            error: function() {
			                alert('Erro ao enviar o formulário de cadastro.');
			            }
			        });
			    });
    

});
