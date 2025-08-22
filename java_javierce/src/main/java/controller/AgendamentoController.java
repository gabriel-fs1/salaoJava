package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;

import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.ProfissionalDAO;
import dao.ServicoDAO; // Será útil no doPost
import dao.AgendamentoDAO; // Será útil no doPost
import model.AgendamentoModel;
import model.ServicoModel;
import model.UsuarioModel;
import service.AgendamentoService;

@WebServlet("/AgendamentoController")
public class AgendamentoController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String acao = request.getParameter("acao");


        try {
            switch (acao) {
                case "listarProfissionais":
                    listarProfissionaisPorServico(request, response);
                    break;
                case "listarHorarios":
                    listarHorariosDisponiveis(request, response);
                    break;
          
            }
        } catch (ClassNotFoundException e) {
            throw new ServletException(e);
        }
    	
    }
    
    

    private void listarProfissionaisPorServico(HttpServletRequest request, HttpServletResponse response) throws IOException, ClassNotFoundException {
        int idServico = Integer.parseInt(request.getParameter("idServico"));
        
        ProfissionalDAO profissionalDAO = new ProfissionalDAO();
        List<UsuarioModel> profissionais = profissionalDAO.listarProfissionaisPorServico(idServico);

       
        StringBuilder jsonBuilder = new StringBuilder();
        jsonBuilder.append("[");
        for (int i = 0; i < profissionais.size(); i++) {
            UsuarioModel p = profissionais.get(i);
            jsonBuilder.append("{");
            jsonBuilder.append("\"idUsuario\":").append(p.getIdUsuario()).append(",");
            jsonBuilder.append("\"nome\":\"").append(p.getNome()).append("\"");
            jsonBuilder.append("}");
            if (i < profissionais.size() - 1) {
                jsonBuilder.append(",");
            }
        }
        jsonBuilder.append("]");
        

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        out.print(jsonBuilder.toString());
        out.flush();
    }

    private void listarHorariosDisponiveis(HttpServletRequest request, HttpServletResponse response) throws IOException, ClassNotFoundException {
     
        String idProfissionalParam = request.getParameter("idProfissional");
        int idServico = Integer.parseInt(request.getParameter("idServico"));
        LocalDate data = LocalDate.parse(request.getParameter("data"));

        AgendamentoService agendamentoService = new AgendamentoService();
        List<String> horarios = agendamentoService.encontrarHorariosVagos(idProfissionalParam, idServico, data);

       
        StringBuilder jsonBuilder = new StringBuilder();
        jsonBuilder.append("[");
        for (int i = 0; i < horarios.size(); i++) {
            jsonBuilder.append("\"").append(horarios.get(i)).append("\"");
            if (i < horarios.size() - 1) {
                jsonBuilder.append(",");
            }
        }
        jsonBuilder.append("]");
       
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        out.print(jsonBuilder.toString());
        out.flush();
    }
    
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        try {
          
            HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("idUsuario") == null) {
                out.print("{\"status\":\"erro\", \"mensagem\":\"Sessão expirou. Por favor, faça o login novamente para agendar.\"}");
                out.flush();
                return;
            }
            int idUsuarioCliente = (int) session.getAttribute("idUsuario");

        
            int idServico = Integer.parseInt(request.getParameter("servico"));
            String idProfissionalParam = request.getParameter("profissional");
            LocalDate data = LocalDate.parse(request.getParameter("data"));
            LocalTime horario = LocalTime.parse(request.getParameter("horario"));

          
            int idUsuarioProfissional;
            if ("any".equals(idProfissionalParam)) {
                ProfissionalDAO profissionalDAO = new ProfissionalDAO();
                List<UsuarioModel> especialistas = profissionalDAO.listarProfissionaisPorServico(idServico);
                if (especialistas.isEmpty()) {
                    throw new Exception("Nenhum profissional habilitado para este serviço foi encontrado.");
                }
               
                idUsuarioProfissional = especialistas.get(0).getIdUsuario();
            } else {
               
                idUsuarioProfissional = Integer.parseInt(idProfissionalParam);
            }
            
         
            ServicoDAO servicoDAO = new ServicoDAO();
            ServicoModel servico = servicoDAO.buscarPorId(idServico);
            
            AgendamentoModel novoAgendamento = new AgendamentoModel();
          
            UsuarioModel cliente = new UsuarioModel();
            cliente.setIdUsuario(idUsuarioCliente);
            
           
            UsuarioModel profissional = new UsuarioModel();
            profissional.setIdUsuario(idUsuarioProfissional);

            novoAgendamento.setCliente(cliente);
            novoAgendamento.setProfissional(profissional);
            novoAgendamento.setServico(servico);
            novoAgendamento.setDataHoraInicio(LocalDateTime.of(data, horario));
            novoAgendamento.setDataHoraFim(novoAgendamento.getDataHoraInicio().plusMinutes(servico.getDuracaoMinutos()));
            novoAgendamento.setStatus("Confirmado");
            
            
            AgendamentoDAO agendamentoDAO = new AgendamentoDAO();
            agendamentoDAO.salvar(novoAgendamento);

           
            out.print("{\"status\":\"sucesso\", \"mensagem\":\"Agendamento realizado com sucesso!\"}");

        } catch (Exception e) {
            e.printStackTrace();
            out.print("{\"status\":\"erro\", \"mensagem\":\"Ocorreu um erro no servidor ao tentar agendar: " + e.getMessage() + "\"}");
        }
        
        out.flush();
    }
}
