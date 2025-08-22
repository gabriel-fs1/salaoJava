package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import model.AdministradorModel; // Você precisará do AdministradorModel

public class UsuarioAdminDAO {
    private DAO daoUtil;

    public UsuarioAdminDAO() {
        daoUtil = new DAO();
    }

    /**
     * Busca todos os dados de um administrador específico pelo seu ID da tabela 'administrador'.
     * Este método usa um JOIN para combinar informações das tabelas 'usuarios' e 'administrador'.
     * @param idAdministrador O ID único do administrador (da tabela administrador).
     * @return Um objeto AdministradorModel preenchido com todos os dados, ou null se não for encontrado.
     * @throws ClassNotFoundException
     */
    public AdministradorModel buscarPorId(int idAdministrador) throws ClassNotFoundException {
        AdministradorModel admin = null;
        
     
        String sql = "SELECT u.*, a.idAdministrador " + 
                     "FROM usuarios u " +
                     "JOIN administrador a ON u.idUsuario = a.idUsuario " +
                     "WHERE a.idAdministrador = ?";

        try (Connection conn = daoUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
           
            stmt.setInt(1, idAdministrador);
            
            ResultSet rs = stmt.executeQuery();

         
            if (rs.next()) {
               
                admin = new AdministradorModel();

                admin.setIdUsuario(rs.getInt("idUsuario"));
                admin.setNome(rs.getString("nome"));
                admin.setEmail(rs.getString("email"));
                admin.setSenha(rs.getString("senha"));
                admin.setTelefone(rs.getString("telefone"));
                admin.setId_nivel(rs.getInt("id_nivel"));
                admin.setCpf(rs.getString("cpf"));
                admin.setCep(rs.getString("cep"));
                admin.setEndereco(rs.getString("endereco"));
                admin.setBairro(rs.getString("bairro"));
                admin.setCidade(rs.getString("cidade"));
                admin.setUf(rs.getString("uf"));
                admin.setAtivo(rs.getString("ativo"));
                admin.setDt_nasc(rs.getDate("dt_nasc"));
                
            
                admin.setIdAdministrador(rs.getInt("idAdministrador"));
                
            }

        } catch (SQLException e) {
            System.err.println("Erro ao buscar administrador por ID: " + e.getMessage());
            e.printStackTrace();
        }
        
        return admin; 
    }

}
