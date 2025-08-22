package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.lang.reflect.Type;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonElement;
import com.google.gson.JsonPrimitive;
import com.google.gson.JsonSerializationContext;
import com.google.gson.JsonSerializer;

import dao.AgendamentoDAO;
import model.AgendamentoModel;

@WebServlet("/ReadAgendamentoController")
public class ReadAgendamentoController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final AgendamentoDAO dao = new AgendamentoDAO();
    private final Gson gson = new GsonBuilder()
        .registerTypeAdapter(LocalDateTime.class, new JsonSerializer<LocalDateTime>() {
            private final DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
            @Override
            public JsonElement serialize(LocalDateTime src, Type typeOfSrc, JsonSerializationContext context) {
                return new JsonPrimitive(formatter.format(src));
            }
        }).create();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);

       
        if (session == null || session.getAttribute("idUsuario") == null) {
            response.sendError(HttpServletResponse.SC_UNAUTHORIZED, "Usuário não autenticado.");
            return;
        }

       
        Integer idUsuarioLogado = (Integer) session.getAttribute("idUsuario");
        Integer idNivel = (Integer) session.getAttribute("id_nivel");
        
        List<AgendamentoModel> agendamentos = new ArrayList<>();

       
        switch (idNivel) {
            case 1: 
                agendamentos = dao.listarAgendamentosPorCliente(idUsuarioLogado);
                break;
            case 2: 
                agendamentos = dao.listarAgendamentosPorProfissional(idUsuarioLogado);
                break;
            case 3: 
                agendamentos = dao.listarTodosAgendamentos();
                break;
            default:
              
                break;
        }
        
     
        String jsonResponse = this.gson.toJson(agendamentos);
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        out.print(jsonResponse);
        out.flush();
    }
}