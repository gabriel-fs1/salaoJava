package model;


public class ClienteModel extends UsuarioModel {
	
    private int idCliente;
    private String alergias;
    

	public ClienteModel() {
        super(); 
    }


    public ClienteModel(UsuarioModel usuario) {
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

	// Getters e Setters
    public int getIdCliente() {
        return idCliente;
    }
    public void setIdCliente(int idCliente) {
        this.idCliente = idCliente;
    }


    public String getAlergias() {
        return alergias;
    }
    public void setAlergias(String alergias) {
        this.alergias = alergias;
    }
}
