$(document).ready(function() {
	new DataTable('#example', {
			    ajax:  'java_javierce/AgendamentoController',
				columns: [
		            { title: "ID Agendamento" },
		            { title: "Nome Cliente" },
		            { title: "Nome Profissional" },
		            { title: "Serviço" },
					{ title: "Data Inicio" },
					{ title: "Data Fim" },
					{ title: "Observações" },
					{ title: "Status"}
			    ],
			    language: {
			        url: 'https://cdn.datatables.net/plug-ins/1.13.6/i18n/pt-BR.json'
			    }			,
				            responsive: true,
				            paging: true,
				            searching: true,
				            info: true,
				            lengthMenu: [[10, 25, 50, -1], [10, 25, 50, "Todos"]],
							autoWidth: false,
			});
})