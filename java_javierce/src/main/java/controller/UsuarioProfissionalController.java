package controller;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


import dao.UsuarioProfissionalDAO;

import model.ProfissionalModel;

/**
 * Servlet implementation class UsuarioProfissionalController
 */
@WebServlet("/UsuarioProfissionalController")
public class UsuarioProfissionalController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UsuarioProfissionalController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	 @Override
	    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	        request.setCharacterEncoding("UTF-8");
	        response.setContentType("text/plain");
	        response.setCharacterEncoding("UTF-8");

	        PrintWriter out = response.getWriter();
	        String strOut = "";
	        try {
	     
	        	
	            String nome = request.getParameter("nome").replace("'", "");
	            String email = request.getParameter("email").replace("'", "");
	            String senha = request.getParameter("senha").replace("'", "");
	            String telefone = request.getParameter("telefone").replace("'", "");
	            String cpf = request.getParameter("cpf").replace("'", "");
	            String cep = request.getParameter("cep").replace("'", "");
	            String endereco = request.getParameter("endereco").replace("'", "");
	            String bairro = request.getParameter("bairro").replace("'", "");
	            String cidade = request.getParameter("cidade").replace("'", "");
	            String uf = request.getParameter("uf").replace("'", "");
	            java.sql.Date dt_nasc = java.sql.Date.valueOf(request.getParameter("dt_nasc"));
	            
	            String especialidade = request.getParameter("especialidade").replace("'", "");
	            
	          
	            ProfissionalModel profissional = new ProfissionalModel();
	            profissional.setNome(nome);
	            profissional.setEmail(email);
	            profissional.setSenha(senha); 
	            profissional.setTelefone(telefone);
	            profissional.setId_nivel(2); 
	            profissional.setCpf(cpf);
	            profissional.setCep(cep);
	            profissional.setEndereco(endereco);
	            profissional.setBairro(bairro);
	            profissional.setCidade(cidade);
	            profissional.setUf(uf);
	            profissional.setAtivo("S");
	            profissional.setDt_nasc(dt_nasc);
	            profissional.setEspecialidade(especialidade);

	            UsuarioProfissionalDAO dao = new UsuarioProfissionalDAO();
	            boolean sucesso = dao.cadastrarUsuarioProfissional(profissional);


	            if (sucesso) {

	                strOut = "{ \"insert\":\"true\" }";
	            } else {
	                strOut = "{ \"insert\":\"false\" }";
	                out.print("Erro ao cadastrar. Tente novamente.");
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	            out.print("Erro interno no servidor.");
	        } finally {
	        	System.out.println(strOut);
	        	out.print(strOut);
	            out.close();
	        }
	    }

}
