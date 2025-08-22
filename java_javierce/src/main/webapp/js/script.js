// Menu Hambúrguer
// Menu Hambúrguer
document.addEventListener("DOMContentLoaded", function () {
  const menuToggle = document.querySelector('.menu-toggle');
  const navLinks = document.querySelector('.navbar-nav');

  if (menuToggle && navLinks) {
    // Alternar o menu ao clicar no botão hambúrguer
    menuToggle.addEventListener('click', (event) => {
      event.stopPropagation(); // Evita que o clique propague para o body
      document.body.classList.toggle('menu-open');
      navLinks.classList.toggle('active');
    });

    // Fechar o menu ao clicar fora
    document.body.addEventListener('click', () => {
      if (document.body.classList.contains('menu-open')) {
        document.body.classList.remove('menu-open');
        navLinks.classList.remove('active');
      }
    });

    // Evitar que cliques dentro do menu fechem o menu
    navLinks.addEventListener('click', (event) => {
      event.stopPropagation();
    });
  } else {
    console.error("Elementos .menu-toggle ou .navbar-nav não encontrados.");
  }
});


// Exemplo de script para animações ou interações futuras
document.addEventListener("DOMContentLoaded", function () {
  console.log("Site carregado com sucesso!");

  // Exemplo: Adicionar classe 'active' ao link da página atual
  const currentPage = window.location.hash || "#";
  document.querySelectorAll(".tab").forEach(link => {
    if (link.getAttribute("href") === currentPage) {
      link.classList.add("active");
    }
  });
});

// Animações ao rolar a página
document.addEventListener("DOMContentLoaded", function () {
  const observer = new IntersectionObserver((entries) => {
    entries.forEach((entry) => {
      if (entry.isIntersecting) {
        entry.target.classList.add("fade-in");
        observer.unobserve(entry.target); // Remove o observador após a animação
      }
    });
  }, { threshold: 0.2 });

  // Aplicar animação aos elementos com a classe 'animate'
  document.querySelectorAll(".animate").forEach((element) => {
    observer.observe(element);
  });
});

// Máscara para telefone
$(document).ready(function () {
  $('#telefone-fixo').mask('(00) 0000-0000');
  $('#telefone-movel').mask('(00) 00000-0000');

  // Mostrar/esconder senha
  $('#toggle-senha').click(function () {
    const senhaInput = $('#senha');
    const tipo = senhaInput.attr('type') === 'password' ? 'text' : 'password';
    senhaInput.attr('type', tipo);
    $(this).find('i').toggleClass('fa-eye fa-eye-slash');
  });

  // Preview da foto de perfil
  $('#foto-perfil').on('change', function (event) {
    const file = event.target.files[0];
    if (file) {
      const reader = new FileReader();
      reader.onload = function (e) {
        $('#preview-foto').attr('src', e.target.result).removeClass('d-none');
      };
      reader.readAsDataURL(file);
    }
  });

  // Validação básica do formulário
  $('#cadastro-form').on('submit', function (e) {
    e.preventDefault();
    alert('Cadastro realizado com sucesso!');
    // Aqui você pode redirecionar para a página pessoal do usuário
    window.location.href = 'pagina_pessoal.html';
  });
});

function myFunction() {
    var input, filter, table, tr, td, i, txtValue;
    input = document.getElementById("myInput");
    filter = input.value.toUpperCase();
    table = document.getElementById("myTable");
    tr = table.getElementsByTagName("tr");
    for (i = 0; i < tr.length; i++) {
        td = tr[i].getElementsByTagName("td")[0];
        if (td) {
            txtValue = td.textContent || td.innerText;
            if (txtValue.toUpperCase().indexOf(filter) > -1) {
                tr[i].style.display = "";
            } else {
                tr[i].style.display = "none";
            }
        }       
    }
}
function alertarLogin() {
    alert("Você precisa estar logado para acessar a página de agendamento!");
    // Opcional: Você pode abrir a sua modal de login aqui também.
     $('#loginModal').modal('show'); 
}
// ========================================================
// === LÓGICA DA PÁGINA DE AGENDAMENTO ===
// ========================================================
$(document).ready(function () {

    // Só executa o código se estivermos na página de agendamento
    // Isso evita erros em outras páginas do site.
    if ($('#booking-summary').length === 0) {
        return;
    }

    // --- 1. SELEÇÃO DE ELEMENTOS DO DOM (jQuery) ---
    const $serviceSelect = $('#service-select');
    const $professionalSelect = $('#professional-select');
    const $priceInfo = $('#service-price-info');
    const $calendarStep = $('#calendar-step');
    const $timeslotStep = $('#timeslot-step'); // Selecionando a etapa de horários

    // --- 2. LÓGICA INICIAL (SELEÇÃO DE SERVIÇO) ---
    $serviceSelect.on('change', function () {
        const $selectedOption = $(this).find('option:selected');
        
        if ($selectedOption.val()) {
            const price = parseFloat($selectedOption.data('price')).toFixed(2);
            const priceType = $selectedOption.data('price-type');

            let priceText = '';
            if (priceType === 'FIXO') {
                priceText = `Valor: R$ ${price.replace('.', ',')}`;
            } else if (priceType === 'A_PARTIR_DE') {
                priceText = `A partir de R$ ${price.replace('.', ',')}`;
            }
            $priceInfo.text(priceText);

            $professionalSelect.prop('disabled', false);
            $professionalSelect.find('option[disabled]').text('Selecione um profissional...');

            $calendarStep.slideDown(); // Efeito de deslizar para mostrar
        } else {
            $priceInfo.text('');
            $professionalSelect.prop('disabled', true);
            $professionalSelect.find('option[disabled]').text('Primeiro, escolha um serviço');
            $calendarStep.slideUp(); // Esconde com efeito
            $timeslotStep.slideUp(); // Esconde também os horários
        }
    });

    // --- 3. LÓGICA DO CALENDÁRIO DINÂMICO ---
    const $currentMonthYear = $('#current-month-year');
    const $calendarDays = $('#calendar-days');
    const $prevMonthBtn = $('#prev-month-btn');
    const $nextMonthBtn = $('#next-month-btn');

    // Usando a data atual como ponto de partida
    let currentDate = new Date(); // Data atual do sistema
    currentDate.setDate(1); // Focamos no primeiro dia do mês

    function renderCalendar() {
        const month = currentDate.getMonth();
        const year = currentDate.getFullYear();
        
        // Mapeia o nome do mês em português
        const monthNames = ["Janeiro", "Fevereiro", "Março", "Abril", "Maio", "Junho", "Julho", "Agosto", "Setembro", "Outubro", "Novembro", "Dezembro"];
        $currentMonthYear.text(`${monthNames[month]} ${year}`);

        $calendarDays.empty(); // Limpa os dias anteriores

        const firstDayOfMonth = new Date(year, month, 1).getDay();
        const daysInMonth = new Date(year, month + 1, 0).getDate();

        // Adiciona células vazias para os dias antes do início do mês
        for (let i = 0; i < firstDayOfMonth; i++) {
            $calendarDays.append('<div class="calendar-day empty"></div>');
        }

        // Adiciona os dias do mês
        const today = new Date();
        for (let day = 1; day <= daysInMonth; day++) {
            const dayDate = new Date(year, month, day);
            const $dayCell = $(`<div class="calendar-day">${day}</div>`);
            
            // Adiciona classe para o dia de hoje
            if (day === today.getDate() && month === today.getMonth() && year === today.getFullYear()) {
                $dayCell.addClass('today');
            }

            // Lógica de disponibilidade (por enquanto, todos disponíveis a partir de hoje)
            if (dayDate < today.setHours(0,0,0,0)) {
                $dayCell.addClass('unavailable');
            } else {
                // Aqui virá a lógica para verificar com o backend se o dia tem horários
                $dayCell.addClass('available'); 
                $dayCell.data('date', `${year}-${String(month + 1).padStart(2, '0')}-${String(day).padStart(2, '0')}`);
            }

            $calendarDays.append($dayCell);
        }
    }

    $prevMonthBtn.on('click', function () {
        currentDate.setMonth(currentDate.getMonth() - 1);
        renderCalendar();
    });

    $nextMonthBtn.on('click', function () {
        currentDate.setMonth(currentDate.getMonth() + 1);
        renderCalendar();
    });

    // Evento de clique nos dias do calendário
    $calendarDays.on('click', '.calendar-day.available', function() {
        // Remove a seleção de qualquer outro dia
        $('.calendar-day.selected').removeClass('selected');
        // Adiciona a classe ao dia clicado
        $(this).addClass('selected');

        // Mostra a seção de horários
        const selectedDate = $(this).data('date');
        $('#selected-date-info').text(new Date(selectedDate + 'T00:00:00').toLocaleDateString('pt-BR'));
        $timeslotStep.slideDown();

        // **PRÓXIMO PASSO:** Aqui faremos a chamada ao backend (Java) para buscar os horários
        // para a `selectedDate` e preencher a div `#available-times`.
        $('#available-times').html('<p>Buscando horários...</p>'); // Feedback para o usuário
    });

    // Inicia o calendário quando a página carrega
    renderCalendar();
});




// ========================================================
// === LÓGICA DA PÁGINA DE AGENDAMENTO (UNIFICADA) ===
// ========================================================
$(document).ready(function() {

    // Só executa o código de agendamento se os elementos existirem.
    if ($('#booking-summary').length === 0) {
        return;
    }

    // --- 1. SELEÇÃO DE ELEMENTOS E ESTADO GLOBAL ---
    const $serviceSelect = $('#service-select');
    const $professionalSelect = $('#professional-select');
    const $priceInfo = $('#service-price-info');
    const $calendarStep = $('#calendar-step');
    const $timeslotStep = $('#timeslot-step');
    const $paymentStep = $('#payment-step');
    const $availableTimes = $('#available-times');
    const $confirmButton = $('#confirm-button');
    const $currentMonthYear = $('#current-month-year');
    const $calendarDays = $('#calendar-days');
    
    // Objeto para guardar as escolhas do usuário
    let agendamento = {
        servicoId: null,
        servicoNome: '',
        servicoPreco: 0,
        profissionalId: null,
        profissionalNome: '',
        data: null,
        horario: null
    };

    // --- 2. AJAX 1: BUSCAR PROFISSIONAIS ---
    $serviceSelect.on('change', function() {
        const $selectedOption = $(this).find('option:selected');
        agendamento.servicoId = $(this).val();
        
        resetProfessionalStep();
        resetCalendarStep();
        resetTimeslotStep();
        resetPaymentStep();

        if (!agendamento.servicoId) return;

        agendamento.servicoNome = $selectedOption.text().trim();
        agendamento.servicoPreco = parseFloat($selectedOption.data('price')).toFixed(2);
        $priceInfo.text(`Valor: R$ ${agendamento.servicoPreco.replace('.', ',')}`);
        
        $calendarStep.slideDown();
        $professionalSelect.prop('disabled', true).html('<option value="">Carregando...</option>');

        $.ajax({
            url: '/java_javierce/AgendamentoController',
            type: 'GET',
            data: {
                acao: 'listarProfissionais',
                idServico: agendamento.servicoId
            },
            success: function(profissionais) {
                $professionalSelect.prop('disabled', false);
                $professionalSelect.html('<option value="" selected>Selecione um Profissional</option>');
                $.each(profissionais, function(i, profissional) {
                    $professionalSelect.append($('<option>', {
                        value: profissional.idUsuario,
                        text: profissional.nome
                    }));
                });
            },
            error: function(jqXHR, textStatus, errorThrown) {
                console.error("Erro AJAX:", textStatus, errorThrown);
                alert('Erro ao buscar profissionais. Verifique o console para mais detalhes.');
                $professionalSelect.html('<option value="">Erro ao carregar</option>');
            }
        });
    });

    // --- 3. LÓGICA DO CALENDÁRIO ---
    let currentDate = new Date();
    currentDate.setDate(1);

    function renderCalendar() {
        const month = currentDate.getMonth();
        const year = currentDate.getFullYear();
        const monthNames = ["Janeiro", "Fevereiro", "Março", "Abril", "Maio", "Junho", "Julho", "Agosto", "Setembro", "Outubro", "Novembro", "Dezembro"];
        $currentMonthYear.text(`${monthNames[month]} ${year}`);
        $calendarDays.empty();
        const firstDayOfMonth = new Date(year, month, 1).getDay();
        const daysInMonth = new Date(year, month + 1, 0).getDate();

        for (let i = 0; i < firstDayOfMonth; i++) {
            $calendarDays.append('<div class="calendar-day empty"></div>');
        }

        const today = new Date();
        for (let day = 1; day <= daysInMonth; day++) {
            const dayDate = new Date(year, month, day);
            const $dayCell = $(`<div class="calendar-day">${day}</div>`);
            if (day === today.getDate() && month === today.getMonth() && year === today.getFullYear()) {
                $dayCell.addClass('today');
            }
            if (dayDate < today.setHours(0, 0, 0, 0) || dayDate.getDay() === 0 || dayDate.getDay() === 1) {
                $dayCell.addClass('unavailable');
            } else {
                $dayCell.addClass('available');
                $dayCell.data('date', `${year}-${String(month + 1).padStart(2, '0')}-${String(day).padStart(2, '0')}`);
            }
            $calendarDays.append($dayCell);
        }
    }
    
    $('#prev-month-btn').on('click', function() { currentDate.setMonth(currentDate.getMonth() - 1); renderCalendar(); });
    $('#next-month-btn').on('click', function() { currentDate.setMonth(currentDate.getMonth() + 1); renderCalendar(); });
    
    // --- 4. AJAX 2: BUSCAR HORÁRIOS ---
    $calendarDays.on('click', '.calendar-day.available', function() {
        $('.calendar-day.selected').removeClass('selected');
        $(this).addClass('selected');

        agendamento.data = $(this).data('date');
        agendamento.profissionalId = $professionalSelect.val();
        
        resetTimeslotStep();
        resetPaymentStep();

        if (!agendamento.profissionalId) {
            alert("Erro: O profissional não foi selecionado corretamente.");
            return;
        }

        $timeslotStep.slideDown();
        $('#selected-date-info').text(new Date(agendamento.data + 'T00:00:00').toLocaleDateString('pt-BR'));
        $availableTimes.html('<p>Buscando horários...</p>');

        $.ajax({
            url: '/java_javierce/AgendamentoController',
            type: 'GET',
            data: {
                acao: 'listarHorarios',
                idProfissional: agendamento.profissionalId,
                idServico: agendamento.servicoId,
                data: agendamento.data
            },
            success: function(horarios) {
                $availableTimes.html('');
                if (horarios.length === 0) {
                    $availableTimes.html('<p class="text-danger">Nenhum horário disponível para esta data.</p>');
                } else {
                    $.each(horarios, function(i, horario) {
                        const btn = `<button type="button" class="btn btn-outline-primary m-1 time-slot-btn">${horario}</button>`;
                        $availableTimes.append(btn);
                    });
                }
            },
            error: function() {
                alert('Erro ao buscar horários.');
                $availableTimes.html('<p class="text-danger">Não foi possível buscar os horários.</p>');
            }
        });
    });

    // --- 5. SELECIONAR HORÁRIO E ATUALIZAR RESUMO ---
    $availableTimes.on('click', '.time-slot-btn', function() {
        $('.time-slot-btn.selected').removeClass('selected');
        $(this).addClass('selected');
        
        agendamento.horario = $(this).text();
        agendamento.profissionalNome = $professionalSelect.find('option:selected').text();
        
        $('#summary-service').text(agendamento.servicoNome);
        $('#summary-professional').text(agendamento.profissionalNome);
        $('#summary-date').text(new Date(agendamento.data + 'T00:00:00').toLocaleDateString('pt-BR'));
        $('#summary-time').text(agendamento.horario);
        $('#summary-price').text(`R$ ${agendamento.servicoPreco.replace('.', ',')}`);
        
        $paymentStep.slideDown();
        $confirmButton.prop('disabled', false);
    });

    // --- 6. AJAX 3: CONFIRMAR AGENDAMENTO (Botão não está dentro de um form) ---
    $confirmButton.on('click', function() {
        if (!agendamento.servicoId || !agendamento.profissionalId || !agendamento.data || !agendamento.horario) {
            alert('Todos os passos devem ser preenchidos para confirmar.');
            return;
        }
        $(this).prop('disabled', true).text('Confirmando...');
        
        $.ajax({
            url: '/java_javierce/AgendamentoController',
            type: 'POST',
            data: {
                servico: agendamento.servicoId,
                profissional: agendamento.profissionalId,
                data: agendamento.data,
                horario: agendamento.horario
            },
            success: function(response) {
                if (response.status === 'sucesso') {
                    $('main.booking-container').html(`<div class="alert alert-success text-center"><h2>${response.mensagem}</h2><p>Seu agendamento para ${agendamento.servicoNome} com ${agendamento.profissionalNome} no dia ${$('#summary-date').text()} às ${agendamento.horario} foi confirmado!</p></div>`);
                } else {
                    alert(response.mensagem || 'Ocorreu um erro desconhecido.');
                    $confirmButton.prop('disabled', false).text('Confirmar Agendamento');
                }
            },
            error: function() {
                alert('Erro de comunicação ao confirmar o agendamento.');
                $confirmButton.prop('disabled', false).text('Confirmar Agendamento');
            }
        });
    });
	


    // --- FUNÇÕES AUXILIARES ---
    function resetProfessionalStep() { $professionalSelect.prop('disabled', true).html('<option value="">Primeiro, escolha um serviço</option>'); }
    function resetCalendarStep() { $('.calendar-day.selected').removeClass('selected'); }
    function resetTimeslotStep() { $timeslotStep.slideUp(); $availableTimes.html(''); }
    function resetPaymentStep() { $paymentStep.slideUp(); $confirmButton.prop('disabled', true); }
    
    renderCalendar();
});