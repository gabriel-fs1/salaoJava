package model;

import java.sql.Timestamp;
import java.sql.Date;

public class UsuarioModel {
    private int idUsuario;
    private String nome;
    private String email;
    private String senha;
    private String telefone;
    private int id_nivel;
    private Timestamp criado_em;
    private String cpf;
    private String cep;
    private String endereco;
    private String bairro;
    private String cidade;
    private String uf;
    private String ativo;
    private Date dt_nasc;


    public UsuarioModel() {
    }
    
    public UsuarioModel(int idProfissionalFinal) {
    }
    

    public UsuarioModel(int idUsuario, String nome, String email, String senha, String telefone, int id_nivel,
                        Timestamp criado_em, String cpf, String cep, String endereco, String bairro,
                        String cidade, String uf, String ativo, Date dt_nasc) {
        this.idUsuario = idUsuario;
        this.nome = nome;
        this.email = email;
        this.senha = senha;
        this.telefone = telefone;
        this.id_nivel = id_nivel;
        this.criado_em = criado_em;
        this.cpf = cpf;
        this.cep = cep;
        this.endereco = endereco;
        this.bairro = bairro;
        this.cidade = cidade;
        this.uf = uf;
        this.ativo = ativo;
        this.dt_nasc = dt_nasc;
    }
    
    // Getters e Setters
    public int getIdUsuario() {
        return idUsuario;
    }
    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    public String getNome() {
        return nome;
    }
    public void setNome(String nome) {
        this.nome = nome;
    }

    public String getEmail() {
        return email;
    }
    public void setEmail(String email) {
        this.email = email;
    }

    public String getSenha() {
        return senha;
    }
    public void setSenha(String senha) {
        this.senha = senha;
    }

    public String getTelefone() {
        return telefone;
    }
    public void setTelefone(String telefone) {
        this.telefone = telefone;
    }

    public int getId_nivel() {
        return id_nivel;
    }
    public void setId_nivel(int id_nivel) {
        this.id_nivel = id_nivel;
    }

    public Timestamp getCriado_em() {
        return criado_em;
    }
    public void setCriado_em(Timestamp criado_em) {
        this.criado_em = criado_em;
    }

    public String getCpf() {
        return cpf;
    }
    public void setCpf(String cpf) {
        this.cpf = cpf;
    }

    public String getCep() {
        return cep;
    }
    public void setCep(String cep) {
        this.cep = cep;
    }

    public String getEndereco() {
        return endereco;
    }
    public void setEndereco(String endereco) {
        this.endereco = endereco;
    }

    public String getBairro() {
        return bairro;
    }
    public void setBairro(String bairro) {
        this.bairro = bairro;
    }

    public String getCidade() {
        return cidade;
    }
    public void setCidade(String cidade) {
        this.cidade = cidade;
    }

    public String getUf() {
        return uf;
    }
    public void setUf(String uf) {
        this.uf = uf;
    }

    public String getAtivo() {
        return ativo;
    }
    public void setAtivo(String ativo) {
        this.ativo = ativo;
    }
	public Date getDt_nasc() {
		return dt_nasc;
	}
	public void setDt_nasc(Date dt_nasc) {
		this.dt_nasc = dt_nasc;
	}

}
