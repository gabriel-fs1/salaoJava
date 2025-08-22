package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.ProfissionalModel;
import model.ProfissionalServicoModel;
import model.ServicoModel;

public class ProfissionalServicoDAO {
    private DAO daoUtil;

    public ProfissionalServicoDAO() {
        daoUtil = new DAO();
    }

  
    public List<ProfissionalServicoModel> listarTodosComObjetos() throws Exception {
        List<ProfissionalServicoModel> lista = new ArrayList<>();

        String sql = "SELECT u.idUsuario, u.nome AS nome_profissional, " +
                     "s.id_servico, s.nome AS nome_servico " +
                     "FROM profissionais_servicos ps " +
                     "JOIN usuarios u ON ps.id_profissional_usuario = u.idUsuario " +
                     "JOIN servicos s ON ps.id_servico = s.id_servico";

        try (Connection conn = daoUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                ProfissionalServicoModel relacao = new ProfissionalServicoModel();

                ProfissionalModel profissional = new ProfissionalModel();
                profissional.setIdUsuario(rs.getInt("idUsuario"));
                profissional.setNome(rs.getString("nome_profissional"));

                ServicoModel servico = new ServicoModel();
                servico.setIdServico(rs.getInt("id_servico"));
                servico.setNome(rs.getString("nome_servico"));

                relacao.setProfissional(profissional);
                relacao.setServico(servico);

                lista.add(relacao);
            }
        }

        return lista;
    }

    
    public int cadastrarProfissionalServico(int idProfissional, int idServico) throws ClassNotFoundException {
        String sql = "INSERT INTO profissionais_servicos (id_profissional_usuario, id_servico) VALUES (?, ?)";
        int result = 0;

        try (Connection conn = daoUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, idProfissional);
            stmt.setInt(2, idServico);

            result = stmt.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return result;
    }


  
    public int deletarProfissionalServico(int idProfissional, int idServico) throws ClassNotFoundException {
        String sql = "DELETE FROM profissionais_servicos WHERE id_profissional_usuario = ? AND id_servico = ?";
        int result = 0;

        try (Connection conn = daoUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, idProfissional);
            stmt.setInt(2, idServico);

            result = stmt.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return result;
    }
}
