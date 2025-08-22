package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import model.AdministradorModel;
import model.ClienteModel;
import model.ProfissionalModel;
import model.UsuarioModel;

public class LoginDAO {
    private DAO daoUtil;
    
    public LoginDAO() {
        daoUtil = new DAO();
    }
    
    public UsuarioModel loginUsuario(String email, String senha) throws ClassNotFoundException {
        UsuarioModel usuario = null;
        String sqlUsuario = "SELECT * FROM usuarios WHERE email = ? AND senha = ?";

     
        try (Connection conn = daoUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sqlUsuario)) {

            stmt.setString(1, email);
            stmt.setString(2, senha);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                int idNivel = rs.getInt("id_nivel");
                int idUsuario = rs.getInt("idUsuario");

              
                UsuarioModel usuarioBase = new UsuarioModel();
                usuarioBase.setIdUsuario(idUsuario);
                usuarioBase.setNome(rs.getString("nome"));
                usuarioBase.setEmail(rs.getString("email"));
                usuarioBase.setSenha(rs.getString("senha"));
                usuarioBase.setTelefone(rs.getString("telefone"));
                usuarioBase.setId_nivel(idNivel);
              
                switch (idNivel) {
                    case 1: // Cliente
                        String sqlCliente = "SELECT * FROM cliente WHERE idUsuario = ?";
                        try (PreparedStatement stmtCliente = conn.prepareStatement(sqlCliente)) {
                            stmtCliente.setInt(1, idUsuario);
                            ResultSet rc = stmtCliente.executeQuery();
                            if (rc.next()) { 
                                ClienteModel cliente = new ClienteModel(usuarioBase); 
                                cliente.setIdCliente(rc.getInt("idCliente"));
                                cliente.setAlergias(rc.getString("alergias"));
                                usuario = cliente; 
                            } 
                        }
                        break;

                    case 2: // Profissional
                        String sqlProf = "SELECT * FROM profissional WHERE idUsuario = ?";
                        try (PreparedStatement stmtProf = conn.prepareStatement(sqlProf)) {
                            stmtProf.setInt(1, idUsuario);
                            ResultSet rp = stmtProf.executeQuery();
                            if (rp.next()) { 
                                ProfissionalModel profissional = new ProfissionalModel(usuarioBase);
                                profissional.setIdProfissional(rp.getInt("idProfissional"));
                                profissional.setEspecialidade(rp.getString("especialidade"));
                                usuario = profissional; 
                            } 
                        }
                        break;

                    case 3: // Administrador
                        String sqlAdmin = "SELECT * FROM administrador WHERE idUsuario = ?";
                        try (PreparedStatement stmtAdm = conn.prepareStatement(sqlAdmin)) {
                            stmtAdm.setInt(1, idUsuario);
                            ResultSet ra = stmtAdm.executeQuery();
                            if (ra.next()) { 
                                AdministradorModel admin = new AdministradorModel(usuarioBase);
                                admin.setIdAdministrador(ra.getInt("idAdministrador"));
                                usuario = admin; 
                            } 
                        }
                        break;
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return usuario;
    }
}
