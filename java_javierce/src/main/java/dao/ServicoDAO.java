package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.ServicoModel; // Você precisará criar esta classe Model

public class ServicoDAO {
    private DAO daoUtil;

    public ServicoDAO() {
        daoUtil = new DAO();
    }

    /**
     * Retorna uma lista com todos os serviços cadastrados no banco.
     */
    public List<ServicoModel> listarTodos() throws ClassNotFoundException {
        List<ServicoModel> lista = new ArrayList<>();
        String sql = "SELECT * FROM servicos ORDER BY id_servico";

        try (Connection conn = daoUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                ServicoModel servico = new ServicoModel();
                servico.setIdServico(rs.getInt("id_servico"));
                servico.setNome(rs.getString("nome"));
                servico.setDescricao(rs.getString("descricao"));
                servico.setDuracaoMinutos(rs.getInt("duracao_minutos"));
                servico.setPreco(rs.getDouble("preco"));
                lista.add(servico);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    /**
     * Busca um serviço específico pelo seu ID.
     */
    public ServicoModel buscarPorId(int idServico) throws ClassNotFoundException {
        ServicoModel servico = null;
        String sql = "SELECT * FROM servicos WHERE id_servico = ?";

        try (Connection conn = daoUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, idServico);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                servico = new ServicoModel();
                servico.setIdServico(rs.getInt("id_servico"));
                servico.setNome(rs.getString("nome"));
                servico.setDescricao(rs.getString("descricao"));
                servico.setDuracaoMinutos(rs.getInt("duracao_minutos"));
                servico.setPreco(rs.getDouble("preco"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return servico;
    }
    
    public int cadastrarServico(ServicoModel servico) throws ClassNotFoundException {
        String sql = "INSERT INTO servicos (nome, descricao, duracao_minutos, preco) VALUES (?, ?, ?, ?)";

		int result = 0;
        try (Connection conn = daoUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, servico.getNome());
            stmt.setString(2, servico.getDescricao());
            stmt.setInt(3, servico.getDuracaoMinutos());
            stmt.setDouble(4, servico.getPreco());

            result = stmt.executeUpdate(); 



        } catch (SQLException e) {

            e.printStackTrace();
        
        }

		return result;
    }
    
    public int atualizarServico(ServicoModel servico) throws ClassNotFoundException {
		String sql = "UPDATE servicos SET nome = ?, descricao = ?, duracao_minutos = ?, preco = ? WHERE id_servico = ?";

		int result = 0;
		
		try (Connection conn = daoUtil.getConnection();
			 PreparedStatement stmt = conn.prepareStatement(sql)) {
			
			stmt.setString(1, servico.getNome());
			stmt.setString(2, servico.getDescricao());
			stmt.setInt(3, servico.getDuracaoMinutos());
			stmt.setDouble(4, servico.getPreco());
			stmt.setInt(5, servico.getIdServico());
			
			result = stmt.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return result;
    }
    
	public int deletarServico(int idServico) throws ClassNotFoundException {
		String sql = "DELETE FROM servicos WHERE id_servico = ?";
		
		int result = 0;
		
		try (Connection conn = daoUtil.getConnection();
			 PreparedStatement stmt = conn.prepareStatement(sql)) {
			
			stmt.setInt(1, idServico);
			
			result = stmt.executeUpdate();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return result;
	}
	}
