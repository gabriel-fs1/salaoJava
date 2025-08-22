package model;



public class ProfissionalModel extends UsuarioModel {
	
	private int idProfissional;

	private String especialidade;
	
	public ProfissionalModel() {
		super();
	}

    public ProfissionalModel(UsuarioModel usuario) {
        super(
            usuario.getIdUsuario(),
            usuario.getNome(),
            usuario.getEmail(),
            usuario.getSenha(),
            usuario.getTelefone(),
            usuario.getId_nivel(),
            usuario.getCriado_em(),
            usuario.getCpf(),
            usuario.getCep(),
            usuario.getEndereco(),
            usuario.getBairro(),
            usuario.getCidade(),
            usuario.getUf(),
            usuario.getAtivo(),
            usuario.getDt_nasc()
        );
    }

	public int getIdProfissional() {
		return idProfissional;
	}

	public void setIdProfissional(int idProfissional) {
		this.idProfissional = idProfissional;
	}



	public String getEspecialidade() {
		return especialidade;
	}

	public void setEspecialidade(String especialidade) {
		this.especialidade = especialidade;
	}


}
