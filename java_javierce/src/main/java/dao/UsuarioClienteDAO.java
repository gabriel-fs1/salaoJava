package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;


import model.ClienteModel;

public class UsuarioClienteDAO {
    private DAO daoUtil;

    public UsuarioClienteDAO() {
        daoUtil = new DAO();
    }

    public boolean cadastrarUsuarioCliente(ClienteModel cliente) throws ClassNotFoundException {
        String sqlUsuario = "INSERT INTO usuarios (nome, email, senha, telefone, id_nivel, cpf, cep, endereco, bairro, cidade, uf, ativo, dt_nasc) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        String sqlCliente = "INSERT INTO cliente (idUsuario, alergias) VALUES (?, ?)";

        Connection conn = null;
        PreparedStatement psUsuario = null;
        PreparedStatement psCliente = null;
        ResultSet rs = null;

        try {
            conn = daoUtil.getConnection();
            conn.setAutoCommit(false);

           
            psUsuario = conn.prepareStatement(sqlUsuario, PreparedStatement.RETURN_GENERATED_KEYS);
            psUsuario.setString(1, cliente.getNome());
            psUsuario.setString(2, cliente.getEmail());
            psUsuario.setString(3, cliente.getSenha());
            psUsuario.setString(4, cliente.getTelefone());
            psUsuario.setInt(5, cliente.getId_nivel());
            psUsuario.setString(6, cliente.getCpf());
            psUsuario.setString(7, cliente.getCep());
            psUsuario.setString(8, cliente.getEndereco());
            psUsuario.setString(9, cliente.getBairro());
            psUsuario.setString(10, cliente.getCidade());
            psUsuario.setString(11, cliente.getUf());
            psUsuario.setString(12, cliente.getAtivo());
            psUsuario.setDate(13, cliente.getDt_nasc());

            int rowsAffected = psUsuario.executeUpdate();

            if (rowsAffected == 0) {
                conn.rollback();
                return false;
            }

            rs = psUsuario.getGeneratedKeys();
            int idUsuario = 0;
            if (rs.next()) {
                idUsuario = rs.getInt(1);
            } else {
                conn.rollback();
                return false;
            }

           
            psCliente = conn.prepareStatement(sqlCliente);
            psCliente.setInt(1, idUsuario);
            psCliente.setString(2, cliente.getAlergias());

            psCliente.executeUpdate();

            conn.commit(); 
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            try {
                if (conn != null) conn.rollback();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            return false;

        } finally {
            try {
                if (rs != null) rs.close();
                if (psUsuario != null) psUsuario.close();
                if (psCliente != null) psCliente.close();
                if (conn != null) conn.setAutoCommit(true);
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    
    public ClienteModel buscarPorId(int idCliente) throws ClassNotFoundException {
        ClienteModel cliente = null;
        
        String sql = "SELECT u.*, c.idCliente, c.alergias " +
                     "FROM usuarios u " +
                     "JOIN cliente c ON u.idUsuario = c.idUsuario " +
                     "WHERE c.idCliente = ?";

        try (Connection conn = daoUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, idCliente);
            
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
            
                cliente = new ClienteModel();

                cliente.setIdUsuario(rs.getInt("idUsuario"));
                cliente.setNome(rs.getString("nome"));
                cliente.setEmail(rs.getString("email"));
                cliente.setSenha(rs.getString("senha")); 
                cliente.setTelefone(rs.getString("telefone"));
                cliente.setId_nivel(rs.getInt("id_nivel"));
                cliente.setCpf(rs.getString("cpf"));
                cliente.setCep(rs.getString("cep"));
                cliente.setEndereco(rs.getString("endereco"));
                cliente.setBairro(rs.getString("bairro"));
                cliente.setCidade(rs.getString("cidade"));
                cliente.setUf(rs.getString("uf"));
                cliente.setAtivo(rs.getString("ativo"));
                cliente.setDt_nasc(rs.getDate("dt_nasc"));
    
                cliente.setIdCliente(rs.getInt("idCliente"));
                cliente.setAlergias(rs.getString("alergias"));
            }

        } catch (SQLException e) {
            System.err.println("Erro ao buscar cliente por ID: " + e.getMessage());
            e.printStackTrace();
        }
        
        return cliente; 
    }
    
    

}
