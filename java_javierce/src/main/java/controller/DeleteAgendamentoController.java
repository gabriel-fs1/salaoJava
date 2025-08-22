package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.AgendamentoDAO;

@WebServlet("/DeleteAgendamentoController")
public class DeleteAgendamentoController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final AgendamentoDAO dao = new AgendamentoDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);

     
        if (session == null || session.getAttribute("idUsuario") == null) {
            response.sendError(HttpServletResponse.SC_UNAUTHORIZED, "Você precisa estar logado para excluir.");
            return;
        }

        try {
           
            int idAgendamento = Integer.parseInt(request.getParameter("idAgendamento"));

          
            boolean sucesso = dao.excluir(idAgendamento);

            if (sucesso) {
                response.setStatus(HttpServletResponse.SC_OK);
                response.getWriter().write("Agendamento excluído com sucesso.");
                
            } else {
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Ocorreu um erro ao excluir o agendamento no banco de dados.");
            }

        } catch (NumberFormatException e) {
           
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID de agendamento inválido.");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Erro interno do servidor.");
        }
    }
}