package model;

public class ProfissionalServicoModel {
	private ProfissionalModel profissional;
    private ServicoModel servico;
    
    public ProfissionalServicoModel() {
    	
    }
    
	public ProfissionalModel getProfissional() {
		return profissional;
	}
	public void setProfissional(ProfissionalModel profissional) {
		this.profissional = profissional;
	}
	public ServicoModel getServico() {
		return servico;
	}
	public void setServico(ServicoModel servico) {
		this.servico = servico;
	}
    
    
}
