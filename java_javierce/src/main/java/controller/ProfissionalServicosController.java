package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;

import dao.ProfissionalDAO;
import dao.ProfissionalServicoDAO;
import model.ProfissionalModel;
import model.ProfissionalServicoModel;


@WebServlet("/ProfissionalServicosController")
public class ProfissionalServicosController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public ProfissionalServicosController() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        

        try {
            ProfissionalServicoDAO dao = new ProfissionalServicoDAO();
            List<ProfissionalServicoModel> lista = dao.listarTodosComObjetos();

            Gson gson = new GsonBuilder().setPrettyPrinting().create();
            Map<String, Object> responseData = new HashMap<>();
            responseData.put("data", lista);

            String jsonResponse = gson.toJson(responseData);
            response.getWriter().write(jsonResponse);

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"error\": \"Erro ao listar dados.\"}");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        PrintWriter out = response.getWriter();
        String acao = request.getParameter("acao");

        try {
            ProfissionalServicoDAO dao = new ProfissionalServicoDAO();

             if ("deletar".equals(acao)) {
                int idProfissional = Integer.parseInt(request.getParameter("id_profissional_usuario"));
                int idServico = Integer.parseInt(request.getParameter("id_servico"));

                int deletado = dao.deletarProfissionalServico(idProfissional, idServico);

                out.print("{\"delet\": " + (deletado > 0) + "}");

            } else {
            	int idProfissionalUsuario = Integer.parseInt(request.getParameter("id_profissional_usuario"));
            	int idServico = Integer.parseInt(request.getParameter("id_servico"));

            
            	ProfissionalDAO profDAO = new ProfissionalDAO();
           
            	ProfissionalModel profissional = profDAO.buscarPorIdUsuario(idProfissionalUsuario); 

            	
            	if (profissional == null) {
            	   
            	    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            	    out.print("{\"error\": \"Operação não permitida. O usuário informado não é um profissional.\"}");
            	    return;
            	}

      
            	if (profissional.getId_nivel() != 2) {
            	     response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            	    out.print("{\"error\": \"Inconsistência de dados. O usuário não possui o nível de profissional.\"}");
            	    return;
            	}

            
            	ProfissionalServicoDAO psDAO = new ProfissionalServicoDAO();
            	int result = psDAO.cadastrarProfissionalServico(idProfissionalUsuario, idServico);
            	out.print("{\"insert\": " + (result > 0) + "}");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print("{\"error\": \"Erro interno no servidor.\"}");
        } finally {
            out.close();
        }
    }
}
