package controller;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.UsuarioClienteDAO;

import model.ClienteModel;

@WebServlet("/UsuarioClienteController")
public class UsuarioClienteController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public UsuarioClienteController() {
        super();
    }
    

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
            String[] alergiasSelecionadas = request.getParameterValues("alergias");
            String alergias = "";
            if (alergiasSelecionadas != null) {
                alergias = String.join(", ", alergiasSelecionadas);
            }

            java.sql.Date dt_nasc = java.sql.Date.valueOf(request.getParameter("dt_nasc"));
            
           
            ClienteModel cliente = new ClienteModel();
            cliente.setNome(nome);
            cliente.setEmail(email);
            cliente.setSenha(senha); 
            cliente.setTelefone(telefone);
            cliente.setId_nivel(1); 
            cliente.setCpf(cpf);
            cliente.setCep(cep);
            cliente.setEndereco(endereco);
            cliente.setBairro(bairro);
            cliente.setCidade(cidade);
            cliente.setUf(uf);
            cliente.setAtivo("S");
            cliente.setDt_nasc(dt_nasc);
   
            cliente.setAlergias(alergias);

         
            UsuarioClienteDAO dao = new UsuarioClienteDAO();
            boolean sucesso = dao.cadastrarUsuarioCliente(cliente);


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
        	out.print(strOut);
            out.close();
        }
    }
    
   
}
