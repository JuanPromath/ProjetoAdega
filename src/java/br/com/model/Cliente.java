package br.com.model;

import java.util.Date;

/**
 *
 * @author Nicolas Farias
 */

public class Cliente {
    //Atributos
    private long id;
    private String nome_completo;
    private String cpf;
    private Date data_nascimento;
    private String telefone;
    private String email;
    private String endereco;
    private String bairro;
    private String cidade;
    private Date data_cadastro;
    
    // Métodos Construtores
    public Cliente() {        
    } 
    
    public Cliente(long p_id, String p_nome_completo, String p_cpf, Date p_data_nascimento, String p_telefone, String p_email, String p_endereco, String p_bairro, String p_cidade, Date p_data_cadastro) {
        this.id = p_id;
        this.nome_completo = p_nome_completo;
        this.cpf = p_cpf;
        this.data_nascimento = p_data_nascimento;
        this.telefone = p_telefone;
        this.email = p_email;
        this.endereco = p_endereco;
        this.bairro = p_bairro;
        this.cidade = p_cidade;
        this.data_cadastro = p_data_cadastro;
    }

    // M. Setters
    public void setId(long p_id) {
        this.id = p_id;
    }
    public void setNome_completo(String p_nome_completo) {
        this.nome_completo = p_nome_completo;
    }
    public void setCpf(String p_cpf) {
        this.cpf = p_cpf;
    }
    public void setData_nascimento(Date p_data_nascimento) {
        this.data_nascimento = p_data_nascimento;
    }
    public void setTelefone(String p_telefone) {
        this.telefone = p_telefone;
    }
    public void setEmail(String p_email) {
        this.email = p_email;
    }
    public void setEndereco(String p_endereco) {
        this.endereco = p_endereco;
    }
    public void setBairro(String p_bairro) {
        this.bairro = p_bairro;
    }
    public void setCidade(String p_cidade) {
        this.cidade = p_cidade;
    }
    public void setData_cadastro(Date p_data_cadastro) {
        this.data_cadastro = p_data_cadastro;
    }
    
    // M. Getters
    public long getId() {
        return this.id;
    }
    public String getNome_completo() {
        return this.nome_completo;
    }
    public String getCpf() {
        return this.cpf;
    }
    public Date getData_nascimento() {
        return this.data_nascimento;
    }
    public String getTelefone() {
        return this.telefone;
    }
    public String getEmail() {
        return this.email;
    }
    public String getEndereco() {
        return this.endereco;
    }
    public String getBairro() {
        return this.bairro;
    }
    public String getCidade() {
        return this.cidade;
    }
    public Date getData_cadastro() {
        return this.data_cadastro;
    }
}
