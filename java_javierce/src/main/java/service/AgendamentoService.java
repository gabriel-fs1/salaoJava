package service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;


import dao.AgendamentoDAO;
import dao.ProfissionalDAO; // Importe o ProfissionalDAO
import dao.ServicoDAO;
import model.AgendamentoModel;
import model.ServicoModel;
import model.UsuarioModel; // Importe o UsuarioModel

public class AgendamentoService {

    /**
     * Encontra os horários disponíveis.
     * Agora, o método aceita o ID do profissional como String para poder tratar o caso "any".
     */
    public List<String> encontrarHorariosVagos(String idProfissionalParam, int idServico, LocalDate data) throws ClassNotFoundException {
        // --- INÍCIO DA LÓGICA MODIFICADA ---

        int idProfissionalFinal; // Variável que guardará o ID numérico final a ser pesquisado.

        if ("any".equals(idProfissionalParam)) {
            // Se o usuário escolheu "Qualquer Profissional", precisamos encontrar um que possa fazer o serviço.
            ProfissionalDAO profissionalDAO = new ProfissionalDAO();
            List<UsuarioModel> especialistas = profissionalDAO.listarProfissionaisPorServico(idServico);

            if (especialistas.isEmpty()) {

                return new ArrayList<>();
            }
            idProfissionalFinal = especialistas.get(0).getIdUsuario();
            
        } else {
 
            idProfissionalFinal = Integer.parseInt(idProfissionalParam);
        }

        ServicoDAO servicoDAO = new ServicoDAO();
        AgendamentoDAO agendamentoDAO = new AgendamentoDAO();
        
        ServicoModel servico = servicoDAO.buscarPorId(idServico);
        if (servico == null) {
            return new ArrayList<>(); 
        }
        int duracaoServico = servico.getDuracaoMinutos();

        // Usa o ID final que resolvemos acima para buscar a agenda.
        List<AgendamentoModel> agendamentosDoDia = agendamentoDAO.listarPorProfissionalEData(idProfissionalFinal, data);

        LocalTime inicioTrabalho = LocalTime.of(9, 0);
        LocalTime fimTrabalho = LocalTime.of(18, 0);
        int intervaloMinutos = 15;

        List<String> horariosDisponiveis = new ArrayList<>();
        LocalTime slotAtual = inicioTrabalho;

        while (slotAtual.plusMinutes(duracaoServico).isBefore(fimTrabalho.plusSeconds(1))) {
            LocalDateTime inicioSlotProposto = LocalDateTime.of(data, slotAtual);
            LocalDateTime fimSlotProposto = inicioSlotProposto.plusMinutes(duracaoServico);
            
            boolean temConflito = false;
            for (AgendamentoModel agendamentoExistente : agendamentosDoDia) {
                LocalDateTime inicioAgendado = agendamentoExistente.getDataHoraInicio();
                LocalDateTime fimAgendado = agendamentoExistente.getDataHoraFim();

                if (inicioSlotProposto.isBefore(fimAgendado) && fimSlotProposto.isAfter(inicioAgendado)) {
                    temConflito = true;
                    break;
                }
            }

            if (!temConflito) {
                horariosDisponiveis.add(slotAtual.format(DateTimeFormatter.ofPattern("HH:mm")));
            }
            
            slotAtual = slotAtual.plusMinutes(intervaloMinutos);
        }

        return horariosDisponiveis;
    }

    // Você pode adicionar o método de salvar o agendamento aqui também,
    // para manter toda a lógica de negócio do agendamento nesta classe.
}