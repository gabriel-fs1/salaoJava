package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.ProfissionalModel;
import model.UsuarioModel; // Reutilizamos o seu UsuarioModel

public class ProfissionalDAO {
    private DAO daoUtil;

    public ProfissionalDAO() {
        daoUtil = new DAO();
    }

    /**
     * Retorna uma lista de profissionais (como objetos UsuarioModel) que estão
     * habilitados a realizar um serviço específico.
     */
    public List<UsuarioModel> listarProfissionaisPorServico(int idServico) throws ClassNotFoundException {
        List<UsuarioModel> profissionais = new ArrayList<>();
       
        String sql = "SELECT u.* FROM usuarios u " +
                     "JOIN profissionais_servicos ps ON u.idUsuario = ps.id_profissional_usuario " +
                     "WHERE ps.id_servico = ? AND u.ativo = 'S' ORDER BY u.nome";

        try (Connection conn = daoUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, idServico);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
               
                UsuarioModel profissional = new UsuarioModel();
                profissional.setIdUsuario(rs.getInt("idUsuario"));
                profissional.setNome(rs.getString("nome"));
                profissionais.add(profissional);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return profissionais;
    }
    
    public ProfissionalModel buscarPorIdUsuario(int idUsuario) throws ClassNotFoundException {
        ProfissionalModel profissional = null;
       
        String sql = "SELECT u.*, p.idProfissional, p.especialidade " +
                     "FROM usuarios u " +
                     "JOIN profissional p ON u.idUsuario = p.idUsuario " +
                     "WHERE u.idUsuario = ?"; 

        try (Connection conn = daoUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, idUsuario);
            
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                profissional = new ProfissionalModel();
               
                profissional.setIdUsuario(rs.getInt("idUsuario"));
                profissional.setNome(rs.getString("nome"));
                profissional.setEmail(rs.getString("email"));
                profissional.setId_nivel(rs.getInt("id_nivel")); 
              
                profissional.setIdProfissional(rs.getInt("idProfissional"));
                profissional.setEspecialidade(rs.getString("especialidade"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return profissional;
    }
    
    public ProfissionalModel buscarPorId(int idProfissional) throws ClassNotFoundException {
        ProfissionalModel profissional = null;
        
      
        String sql = "SELECT u.*, p.idProfissional, p.especialidade " +
                     "FROM usuarios u " +
                     "JOIN profissional p ON u.idUsuario = p.idUsuario " +
                     "WHERE p.idProfissional = ?";

        try (Connection conn = daoUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
          
            stmt.setInt(1, idProfissional);
            
            ResultSet rs = stmt.executeQuery();    
            if (rs.next()) {
               
                profissional = new ProfissionalModel();
                profissional.setIdUsuario(rs.getInt("idUsuario"));
                profissional.setNome(rs.getString("nome"));
                profissional.setEmail(rs.getString("email"));
                profissional.setSenha(rs.getString("senha")); 
                profissional.setTelefone(rs.getString("telefone"));
                profissional.setId_nivel(rs.getInt("id_nivel"));
                profissional.setCpf(rs.getString("cpf"));
                profissional.setCep(rs.getString("cep"));
                profissional.setEndereco(rs.getString("endereco"));
                profissional.setBairro(rs.getString("bairro"));
                profissional.setCidade(rs.getString("cidade"));
                profissional.setUf(rs.getString("uf"));
                profissional.setAtivo(rs.getString("ativo"));
                profissional.setDt_nasc(rs.getDate("dt_nasc"));
                
                profissional.setIdProfissional(rs.getInt("idProfissional"));
                profissional.setEspecialidade(rs.getString("especialidade"));
            }

        } catch (SQLException e) {
            System.err.println("Erro ao buscar profissional por ID: " + e.getMessage());
            e.printStackTrace();
        }
        
        return profissional; 
    }
    
    public List<UsuarioModel> listarProfissionais() throws Exception {
        List<UsuarioModel> lista = new ArrayList<>();
        String sql = "SELECT id_usuario, nome FROM usuarios WHERE id_nivel = 2";
        try (Connection conn = daoUtil.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
        ResultSet rs = stmt.executeQuery();

        while (rs.next()) {
            UsuarioModel usuario = new UsuarioModel();
            usuario.setIdUsuario(rs.getInt("id_usuario"));
            usuario.setNome(rs.getString("nome"));
            lista.add(usuario);
        }
        return lista;
    }
    }
    
}
