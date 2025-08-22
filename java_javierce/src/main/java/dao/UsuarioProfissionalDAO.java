package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import model.ProfissionalModel;

public class UsuarioProfissionalDAO {
    private DAO daoUtil;

    public UsuarioProfissionalDAO() {
        daoUtil = new DAO();
    }

    public boolean cadastrarUsuarioProfissional(ProfissionalModel profissional) throws ClassNotFoundException {
        String sqlUsuario = "INSERT INTO usuarios (nome, email, senha, telefone, id_nivel, cpf, cep, endereco, bairro, cidade, uf, ativo, dt_nasc) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        String sqlProfissional = "INSERT INTO profissional (idUsuario, especialidade) VALUES (?, ?)";

        Connection conn = null;
        PreparedStatement psUsuario = null;
        PreparedStatement psProfissional = null;
        ResultSet rs = null;

        try {
            conn = daoUtil.getConnection();
            conn.setAutoCommit(false);

            // Inserção na tabela usuarios
            psUsuario = conn.prepareStatement(sqlUsuario, PreparedStatement.RETURN_GENERATED_KEYS);
            psUsuario.setString(1, profissional.getNome());
            psUsuario.setString(2, profissional.getEmail());
            psUsuario.setString(3, profissional.getSenha());
            psUsuario.setString(4, profissional.getTelefone());
            psUsuario.setInt(5, profissional.getId_nivel());
            psUsuario.setString(6, profissional.getCpf());
            psUsuario.setString(7, profissional.getCep());
            psUsuario.setString(8, profissional.getEndereco());
            psUsuario.setString(9, profissional.getBairro());
            psUsuario.setString(10, profissional.getCidade());
            psUsuario.setString(11, profissional.getUf());
            psUsuario.setString(12, profissional.getAtivo());
            psUsuario.setDate(13, profissional.getDt_nasc());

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

            // Inserção na tabela profissional
            psProfissional = conn.prepareStatement(sqlProfissional);
            psProfissional.setInt(1, idUsuario);
            psProfissional.setString(2, profissional.getEspecialidade());

            psProfissional.executeUpdate();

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
                if (psProfissional != null) psProfissional.close();
                if (conn != null) conn.setAutoCommit(true);
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    
    

}
