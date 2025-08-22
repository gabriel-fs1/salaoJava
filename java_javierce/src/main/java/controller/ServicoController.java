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


import dao.ServicoDAO;

import model.ServicoModel;


/**
 * Servlet implementation class ServicoController
 */
@WebServlet("/ServicoController")
public class ServicoController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ServicoController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        String acao = request.getParameter("acao");

        if ("editar".equals(acao)) {
        	
        } else if ("deletar".equals(acao)) {
           
        } else {
           
        }

        try {
            ServicoDAO servicoDAO = new ServicoDAO();
            List<ServicoModel> servicos = servicoDAO.listarTodos();

            Gson gson = new GsonBuilder()
                    .setPrettyPrinting()
                    .create();

            Map<String, Object> responseData = new HashMap<>();
            responseData.put("data", servicos);

            String jsonResponse = gson.toJson(responseData);
            response.getWriter().write(jsonResponse);

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"error\": \"Erro ao listar serviços.\"}");
        }
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        PrintWriter out = response.getWriter();

        String acao = request.getParameter("acao");

        try {
            ServicoDAO dao = new ServicoDAO();

            if ("editar".equals(acao)) {
             
                int id = Integer.parseInt(request.getParameter("id_servico"));
                String nome = request.getParameter("nome").replace("'", "");
                String descricao = request.getParameter("descricao").replace("'", "");
                String duracaoStr = request.getParameter("duracao_minutos").replace(",", "").replace("'", "");
                String precoStr = request.getParameter("preco").replace(",", ".").replace("'", "");

                int duracaoMinutos = Integer.parseInt(duracaoStr);
                double preco = Double.parseDouble(precoStr);

                ServicoModel servico = new ServicoModel();
                servico.setIdServico(id);
                servico.setNome(nome);
                servico.setDescricao(descricao);
                servico.setDuracaoMinutos(duracaoMinutos);
                servico.setPreco(preco);

                int atualizado = dao.atualizarServico(servico);

                out.print("{\"update\": " + (atualizado > 0) + "}");

            } else if ("deletar".equals(acao)) {
           
                int id = Integer.parseInt(request.getParameter("id_servico"));

                int deletado = dao.deletarServico(id);

                out.print("{\"delet\": " + (deletado > 0) + "}");

            } else {
                
                String nome = request.getParameter("nome").replace("'", "");
                String descricao = request.getParameter("descricao").replace("'", "");
                String duracaoStr = request.getParameter("duracao_minutos").replace(",", "").replace("'", "");
                String precoStr = request.getParameter("preco").replace(",", ".").replace("'", "");

                int duracaoMinutos = Integer.parseInt(duracaoStr);
                double preco = Double.parseDouble(precoStr);

                ServicoModel servico = new ServicoModel();
                servico.setNome(nome);
                servico.setDescricao(descricao);
                servico.setDuracaoMinutos(duracaoMinutos);
                servico.setPreco(preco);

                int result = dao.cadastrarServico(servico);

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

