package model;

public class AdministradorModel extends UsuarioModel{
	
	private int idAdministrador;
    
	
	public AdministradorModel() {
		super();
	}
	
    public AdministradorModel(UsuarioModel usuario) {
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
	public int getIdAdministrador() {
		return idAdministrador;
	}
	public void setIdAdministrador(int idAdministrador) {
		this.idAdministrador = idAdministrador;
	}



}
