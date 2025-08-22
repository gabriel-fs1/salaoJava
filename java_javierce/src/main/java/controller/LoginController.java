package controller;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.LoginDAO;
import model.AdministradorModel;
import model.ClienteModel;
import model.ProfissionalModel;
import model.UsuarioModel;


/**
 * Servlet implementation class LoginController
 */
@WebServlet("/LoginController")
public class LoginController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoginController() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		

		String acao = request.getParameter("acao");

	    if ("logout".equals(acao)) {
	       
	        request.getSession().invalidate();

	      
	        response.setStatus(HttpServletResponse.SC_OK);

	        
	        PrintWriter out = response.getWriter();
            response.sendRedirect("index.jsp");
	        out.close();
	        
	    } else {
	       
	        response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Ação inválida.");
	    }

	    
	    
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/plain");
        response.setCharacterEncoding("UTF-8");

        PrintWriter out = response.getWriter();
        String strOut = "";

        String email = request.getParameter("email").replace("'", "");
        String senha = request.getParameter("senha").replace("'", "");

        try {
            LoginDAO dao = new LoginDAO();
            UsuarioModel resultado = dao.loginUsuario(email, senha);

            if (resultado != null) {
                int idNivel = resultado.getId_nivel();

                strOut = "{";
                strOut += "\"login\":\"true\",";
                strOut += "\"idUsuario\":\"" + resultado.getIdUsuario() + "\",";
                strOut += "\"nome\":\"" + resultado.getNome() + "\",";
                strOut += "\"email\":\"" + resultado.getEmail() + "\",";
                strOut += "\"senha\":\"" + resultado.getSenha() + "\",";
                strOut += "\"telefone\":\"" + resultado.getTelefone() + "\",";
                strOut += "\"id_nivel\":\"" + resultado.getId_nivel() + "\",";
                strOut += "\"criado_em\":\"" + resultado.getCriado_em() + "\",";
                strOut += "\"cpf\":\"" + resultado.getCpf() + "\",";
                strOut += "\"cep\":\"" + resultado.getCep() + "\",";
                strOut += "\"endereco\":\"" + resultado.getEndereco() + "\",";
                strOut += "\"bairro\":\"" + resultado.getBairro() + "\",";
                strOut += "\"cidade\":\"" + resultado.getCidade() + "\",";
                strOut += "\"uf\":\"" + resultado.getUf() + "\",";

                HttpSession session = request.getSession();
                session.setAttribute("login", true);
                session.setAttribute("idUsuario", resultado.getIdUsuario());
                session.setAttribute("nome", resultado.getNome());
                session.setAttribute("email", resultado.getEmail());
                session.setAttribute("senha", resultado.getSenha());
                session.setAttribute("telefone", resultado.getTelefone());
                session.setAttribute("id_nivel", resultado.getId_nivel());
                session.setAttribute("criado_em", resultado.getCriado_em());
                session.setAttribute("cpf", resultado.getCpf());
                session.setAttribute("cep", resultado.getCep());
                session.setAttribute("endereco", resultado.getEndereco());
                session.setAttribute("bairro", resultado.getBairro());
                session.setAttribute("cidade", resultado.getCidade());
                session.setAttribute("uf", resultado.getUf());

                
                switch (idNivel) {
                    case 1:
                        ClienteModel cliente = (ClienteModel) resultado;
                        strOut += "\"idCliente\":\"" + cliente.getIdCliente() + "\",";
                        strOut += "\"alergias\":\"" + cliente.getAlergias() + "\",";
                        strOut += "\"id_nivel\":\"" + cliente.getId_nivel() + "\"";
                        session.setAttribute("idCliente", cliente.getIdCliente());
                        session.setAttribute("alergias", cliente.getAlergias());
                        session.setAttribute("id_nivel", cliente.getId_nivel());
                        
                        break;
                    case 2:
                        ProfissionalModel profissional = (ProfissionalModel) resultado;
                        strOut += "\"idProfissional\":\"" + profissional.getIdProfissional() + "\",";
                        strOut += "\"especialidade\":\"" + profissional.getEspecialidade() + "\",";
                        strOut += "\"id_nivel\":\"" + profissional.getId_nivel() + "\"";
                        session.setAttribute("idProfissional", profissional.getIdProfissional());
                        session.setAttribute("especialidade", profissional.getEspecialidade());
						session.setAttribute("id_nivel", profissional.getId_nivel());
						
                        break;
                    case 3:
                        AdministradorModel admin = (AdministradorModel) resultado;
                        strOut += "\"idAdministrador\":\"" + admin.getIdAdministrador() + "\",";
                        strOut += "\"id_nivel\":\"" + admin.getId_nivel() + "\"";
                        session.setAttribute("idAdministrador", admin.getIdAdministrador());
						session.setAttribute("id_nivel", admin.getId_nivel());
						
                        break;
                }

                strOut += "}";
                

            } else {
                strOut = "{ \"login\":\"false\" }";
                request.getSession().setAttribute("login", false);
            }

        } catch (Exception e) {
            e.printStackTrace();
            
            out.print("Ocorreu um erro no servidor. Tente novamente mais tarde.");
            return;
        }

        out.println(strOut);
    }


}
