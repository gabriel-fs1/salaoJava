package dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import model.AgendamentoModel;
import model.ServicoModel;
import model.UsuarioModel; // Usaremos o UsuarioModel para Cliente e Profissional


public class AgendamentoDAO {
    private DAO daoUtil;

    public AgendamentoDAO() {
        daoUtil = new DAO();
    }

    /**
     * Lista todos os agendamentos de um profissional em uma data específica,
     * retornando os objetos AgendamentoModel com seus sub-objetos preenchidos.
     */
    public List<AgendamentoModel> listarPorProfissionalEData(int idProfissionalUsuario, LocalDate data) throws ClassNotFoundException {
        List<AgendamentoModel> agendamentos = new ArrayList<>();
      
        String sql = "SELECT a.*, s.*, " +
                     "c.idUsuario AS cliente_id, c.nome AS cliente_nome, " +
                     "p.idUsuario AS prof_id, p.nome AS prof_nome " +
                     "FROM agendamentos a " +
                     "JOIN servicos s ON a.id_servico = s.id_servico " +
                     "JOIN usuarios c ON a.id_cliente_usuario = c.idUsuario " +
                     "JOIN usuarios p ON a.id_profissional_usuario = p.idUsuario " +
                     "WHERE a.id_profissional_usuario = ? AND DATE(a.data_hora_inicio) = ?";

        try (Connection conn = daoUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, idProfissionalUsuario);
            stmt.setDate(2, Date.valueOf(data));
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
              
                UsuarioModel cliente = new UsuarioModel();
                cliente.setIdUsuario(rs.getInt("cliente_id"));
                cliente.setNome(rs.getString("cliente_nome"));

                UsuarioModel profissional = new UsuarioModel();
                profissional.setIdUsuario(rs.getInt("prof_id"));
                profissional.setNome(rs.getString("prof_nome"));
                
                ServicoModel servico = new ServicoModel();
                servico.setIdServico(rs.getInt("id_servico"));
                servico.setNome(rs.getString("nome"));
                servico.setDuracaoMinutos(rs.getInt("duracao_minutos"));
                
                AgendamentoModel agendamento = new AgendamentoModel();
                agendamento.setIdAgendamento(rs.getInt("id_agendamento"));
                agendamento.setDataHoraInicio(rs.getTimestamp("data_hora_inicio").toLocalDateTime());
                agendamento.setDataHoraFim(rs.getTimestamp("data_hora_fim").toLocalDateTime());
                
             
                agendamento.setCliente(cliente);
                agendamento.setProfissional(profissional);
                agendamento.setServico(servico); 

                agendamentos.add(agendamento);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return agendamentos;
    }
    
    public List<AgendamentoModel> listarPorCliente(int idCliente) {
    	List<AgendamentoModel> agendamentos = new ArrayList<>();
		String sql = "SELECT * FROM agendamentos WHERE id_cliente_usuario = ?";
		
		try (Connection conn = daoUtil.getConnection();
				PreparedStatement stmt = conn.prepareStatement(sql)) {
			
			stmt.setInt(1, idCliente);
			ResultSet rs = stmt.executeQuery();
			
			while (rs.next()) {
				AgendamentoModel agendamento = new AgendamentoModel();
				agendamento.setIdAgendamento(rs.getInt("id_agendamento"));
				agendamento.setDataHoraInicio(rs.getTimestamp("data_hora_inicio").toLocalDateTime());
				agendamento.setDataHoraFim(rs.getTimestamp("data_hora_fim").toLocalDateTime());
				agendamentos.add(agendamento);
			}
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return agendamentos;
    }

    public void salvar(AgendamentoModel agendamento) throws ClassNotFoundException {
        String sql = "INSERT INTO agendamentos (id_cliente_usuario, id_profissional_usuario, id_servico, data_hora_inicio, data_hora_fim, observacoes, status) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = daoUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
          
            stmt.setInt(1, agendamento.getCliente().getIdUsuario());       
            stmt.setInt(2, agendamento.getProfissional().getIdUsuario()); 
            stmt.setInt(3, agendamento.getServico().getIdServico());
            stmt.setTimestamp(4, Timestamp.valueOf(agendamento.getDataHoraInicio()));
            stmt.setTimestamp(5, Timestamp.valueOf(agendamento.getDataHoraFim()));
            stmt.setString(6, agendamento.getObservacoes());
            stmt.setString(7, agendamento.getStatus());

            stmt.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
            throw new RuntimeException("Erro ao salvar agendamento no banco de dados.", e);
        }
    }
    
    public List<AgendamentoModel> listarTodosAgendamentos() {
        List<AgendamentoModel> agendamentos = new ArrayList<>();
       
        String sql = "SELECT a.id_agendamento, a.data_hora_inicio, a.data_hora_fim, a.observacoes, a.status, " +
                     "s.nome AS servico_nome, " +
                     "c.idUsuario AS cliente_id, c.nome AS cliente_nome, " +
                     "p.idUsuario AS profissional_id, p.nome AS profissional_nome " +
                     "FROM agendamentos a " +
                     "JOIN servicos s ON a.id_servico = s.id_servico " +
                     "JOIN usuarios c ON a.id_cliente_usuario = c.idUsuario " +
                     "JOIN usuarios p ON a.id_profissional_usuario = p.idUsuario " +
                     "ORDER BY a.data_hora_inicio DESC";

        try (Connection conn = daoUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                UsuarioModel cliente = new UsuarioModel();
                cliente.setNome(rs.getString("cliente_nome"));
                
                cliente.setIdUsuario(rs.getInt("cliente_id"));

                UsuarioModel profissional = new UsuarioModel();
                profissional.setNome(rs.getString("profissional_nome"));
              
                profissional.setIdUsuario(rs.getInt("profissional_id"));

                ServicoModel servico = new ServicoModel();
                servico.setNome(rs.getString("servico_nome"));

                AgendamentoModel agendamento = new AgendamentoModel();
                agendamento.setIdAgendamento(rs.getInt("id_agendamento"));
                agendamento.setDataHoraInicio(rs.getTimestamp("data_hora_inicio").toLocalDateTime());
                agendamento.setDataHoraFim(rs.getTimestamp("data_hora_fim").toLocalDateTime());
                agendamento.setObservacoes(rs.getString("observacoes"));
                agendamento.setStatus(rs.getString("status"));

                agendamento.setCliente(cliente);
                agendamento.setProfissional(profissional);
                agendamento.setServico(servico);

                agendamentos.add(agendamento);
            }
        } catch (SQLException e) {
            e.printStackTrace(); 
        }
        return agendamentos;
    }
    
    public List<AgendamentoModel> listarAgendamentosPorCliente(int idClienteUsuario) {
        List<AgendamentoModel> agendamentos = new ArrayList<>();
      
        String sql = "SELECT a.id_agendamento, a.data_hora_inicio, a.data_hora_fim, a.observacoes, a.status, " +
                     "s.nome AS servico_nome, " +
                     "c.idUsuario AS cliente_id, c.nome AS cliente_nome, " +
                     "p.idUsuario AS profissional_id, p.nome AS profissional_nome " +
                     "FROM agendamentos a " +
                     "JOIN servicos s ON a.id_servico = s.id_servico " +
                     "JOIN usuarios c ON a.id_cliente_usuario = c.idUsuario " +
                     "JOIN usuarios p ON a.id_profissional_usuario = p.idUsuario " +
                     "WHERE a.id_cliente_usuario = ? " +
                     "ORDER BY a.data_hora_inicio DESC";

        try (Connection conn = daoUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
             
            stmt.setInt(1, idClienteUsuario);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    UsuarioModel cliente = new UsuarioModel();
                    cliente.setNome(rs.getString("cliente_nome"));
                   
                    cliente.setIdUsuario(rs.getInt("cliente_id"));

                    UsuarioModel profissional = new UsuarioModel();
                    profissional.setNome(rs.getString("profissional_nome"));
                 
                    profissional.setIdUsuario(rs.getInt("profissional_id"));

                    ServicoModel servico = new ServicoModel();
                    servico.setNome(rs.getString("servico_nome"));

                    AgendamentoModel agendamento = new AgendamentoModel();
                    agendamento.setIdAgendamento(rs.getInt("id_agendamento"));
                    agendamento.setDataHoraInicio(rs.getTimestamp("data_hora_inicio").toLocalDateTime());
                    agendamento.setDataHoraFim(rs.getTimestamp("data_hora_fim").toLocalDateTime());
                    agendamento.setObservacoes(rs.getString("observacoes"));
                    agendamento.setStatus(rs.getString("status"));
                    agendamento.setCliente(cliente);
                    agendamento.setProfissional(profissional);
                    agendamento.setServico(servico);

                    agendamentos.add(agendamento);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return agendamentos;
    }
    
    
    public List<AgendamentoModel> listarAgendamentosPorProfissional(int idProfissionalUsuario) {
        List<AgendamentoModel> agendamentos = new ArrayList<>();
        String sql = "SELECT a.id_agendamento, a.data_hora_inicio, a.data_hora_fim, a.observacoes, a.status, " +
                     "s.id_servico, s.nome AS servico_nome, s.descricao, s.duracao_minutos, s.preco, " +
                     "c.idUsuario AS cliente_id, c.nome AS cliente_nome, " +
                     "p.idUsuario AS profissional_id, p.nome AS profissional_nome " +
                     "FROM agendamentos a " +
                     "JOIN servicos s ON a.id_servico = s.id_servico " +
                     "JOIN usuarios c ON a.id_cliente_usuario = c.idUsuario " +
                     "JOIN usuarios p ON a.id_profissional_usuario = p.idUsuario " +
                     "WHERE a.id_profissional_usuario = ? " +
                     "ORDER BY a.data_hora_inicio DESC";

        try (Connection conn = daoUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, idProfissionalUsuario);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    UsuarioModel cliente = new UsuarioModel();
                    cliente.setIdUsuario(rs.getInt("cliente_id"));
                    cliente.setNome(rs.getString("cliente_nome"));

                    UsuarioModel profissional = new UsuarioModel();
                    profissional.setIdUsuario(rs.getInt("profissional_id"));
                    profissional.setNome(rs.getString("profissional_nome"));

                    ServicoModel servico = new ServicoModel();
                    servico.setIdServico(rs.getInt("id_servico"));
                    servico.setNome(rs.getString("servico_nome"));
                    servico.setDescricao(rs.getString("descricao"));
                    servico.setDuracaoMinutos(rs.getInt("duracao_minutos"));
                    servico.setPreco(rs.getDouble("preco"));

                    AgendamentoModel agendamento = new AgendamentoModel();
                    agendamento.setIdAgendamento(rs.getInt("id_agendamento"));
                    agendamento.setDataHoraInicio(rs.getTimestamp("data_hora_inicio").toLocalDateTime());
                    agendamento.setDataHoraFim(rs.getTimestamp("data_hora_fim").toLocalDateTime());
                    agendamento.setObservacoes(rs.getString("observacoes"));
                    agendamento.setStatus(rs.getString("status"));

                    agendamento.setCliente(cliente);
                    agendamento.setProfissional(profissional);
                    agendamento.setServico(servico);

                    agendamentos.add(agendamento);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return agendamentos;
    }
    
    public boolean excluir(int idAgendamento) {
       
        String sql = "DELETE FROM agendamentos WHERE id_agendamento = ?";
        
        try (Connection conn = daoUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, idAgendamento);

            int linhasAfetadas = stmt.executeUpdate();
            return linhasAfetadas > 0; 

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    
}