package br.com.dao;

import br.com.model.Cliente;
import java.sql.*;
import java.util.List;
import java.util.ArrayList;

public class ClienteDAO {

    // + cadastrar( Cliente p_cli ): boolean
    public boolean cadastrar(Cliente p_cli) throws ClassNotFoundException {
        Connection conexao = null;
        
        try {
            conexao = ConectaBanco.conectar(); // abrir a conexão
            String sql = "INSERT INTO cliente (nome_completo, cpf, data_nascimento, telefone, email, endereco, bairro, cidade, data_cadastro) VALUES(?, ?, ?, ?, ?, ?, ?, ?, ?)";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, p_cli.getNome_completo());
            pstm.setString(2, p_cli.getCpf());
            
            if (p_cli.getData_nascimento() != null) {
                pstm.setDate(3, new java.sql.Date(p_cli.getData_nascimento().getTime()));
            } else {
                pstm.setNull(3, Types.DATE);
            }
            
            pstm.setString(4, p_cli.getTelefone());
            pstm.setString(5, p_cli.getEmail());
            pstm.setString(6, p_cli.getEndereco());
            pstm.setString(7, p_cli.getBairro());
            pstm.setString(8, p_cli.getCidade());
            
            if (p_cli.getData_cadastro() != null) {
                pstm.setDate(9, new java.sql.Date(p_cli.getData_cadastro().getTime()));
            } else {
                pstm.setDate(9, new java.sql.Date(System.currentTimeMillis()));
            }
            
            pstm.executeUpdate(); // Insert, Update, Delete
            pstm.close();
            
            return true;
        }
        catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            throw new RuntimeException(ex);
            //return false;
        }        
    }
    
    // + consultarId( long p_id ): Cliente
    public Cliente consultarId(long p_id) throws ClassNotFoundException {
        Connection conexao = null;
        
        try {
            conexao = ConectaBanco.conectar(); // abrir a conexão
            String sql = "SELECT * FROM cliente WHERE id_cliente = ?";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setLong(1, p_id);            
            ResultSet rs = pstm.executeQuery(); // SELECT
            
            Cliente cli = new Cliente();
            if (rs.next()) {
                cli.setId(rs.getLong("id_cliente"));
                cli.setNome_completo(rs.getString("nome_completo"));
                cli.setCpf(rs.getString("cpf"));
                cli.setData_nascimento(rs.getDate("data_nascimento"));
                cli.setTelefone(rs.getString("telefone"));
                cli.setEmail(rs.getString("email"));
                cli.setEndereco(rs.getString("endereco"));
                cli.setBairro(rs.getString("bairro"));
                cli.setCidade(rs.getString("cidade"));
                cli.setData_cadastro(rs.getDate("data_cadastro"));
            }
            
            pstm.close();
            rs.close();
            conexao.close();
            return cli;
        }
        catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);            
            return null;
        }         
    }

    // Método alternativo de busca por id mantido para compatibilidade com o JSP
    public Cliente selecionarPorId(long p_id) throws ClassNotFoundException {
        return consultarId(p_id);
    }

    // + excluir( long p_id ): boolean
    public boolean excluir(long p_id) throws ClassNotFoundException {        
        Connection conexao = null;
        
        try {
            conexao = ConectaBanco.conectar(); // abrir a conexão
            String sql = "DELETE FROM cliente WHERE id_cliente = ?";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setLong(1, p_id);
            int resp = pstm.executeUpdate(); // Insert, Update, Delete
            pstm.close();
            
            if (resp == 1) {           
                return true;
            } else {
                return false;                               
            }           
        }
        catch (SQLException ex) {
            //System.out.println("Erro - SQL: " + ex);
            throw new RuntimeException(ex);
            //return false;
        }        
    }
    
    // + alterar( Cliente p_cli ): boolean
    public boolean alterar(Cliente p_cli) throws ClassNotFoundException {        
        Connection conexao = null;
        
        try {
            conexao = ConectaBanco.conectar(); // abrir a conexão
            String sql = "UPDATE cliente SET nome_completo=?, cpf=?, data_nascimento=?, telefone=?, email=?, endereco=?, bairro=?, cidade=?, data_cadastro=? WHERE id_cliente=?";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);
            pstm.setString(1, p_cli.getNome_completo());
            pstm.setString(2, p_cli.getCpf());
            
            if (p_cli.getData_nascimento() != null) {
                pstm.setDate(3, new java.sql.Date(p_cli.getData_nascimento().getTime()));
            } else {
                pstm.setNull(3, Types.DATE);
            }
            
            pstm.setString(4, p_cli.getTelefone());
            pstm.setString(5, p_cli.getEmail());
            pstm.setString(6, p_cli.getEndereco());
            pstm.setString(7, p_cli.getBairro());
            pstm.setString(8, p_cli.getCidade());
            
            if (p_cli.getData_cadastro() != null) {
                pstm.setDate(9, new java.sql.Date(p_cli.getData_cadastro().getTime()));
            } else {
                pstm.setNull(9, Types.DATE);
            }
            
            pstm.setLong(10, p_cli.getId());
            
            int resp = pstm.executeUpdate(); // Insert, Update, Delete
            pstm.close();
            
            if (resp == 1) {           
                return true;
            } else {
                return false;                               
            } 
        }
        catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);
            return false;
        }        
    }

    // Método alternativo de atualização mantido para compatibilidade com o JSP
    public boolean atualizarCliente(Cliente p_cli) throws ClassNotFoundException {
        return alterar(p_cli);
    }
    
    // + consultaGeral( ): List
    public List consultaGeral() throws ClassNotFoundException {        
        List lista = new ArrayList();
        Connection conexao = null;
        
        try {
            conexao = ConectaBanco.conectar(); // abrir a conexão
            String sql = "SELECT * FROM cliente";
            
            PreparedStatement pstm = conexao.prepareStatement(sql);            
            ResultSet rs = pstm.executeQuery(); // SELECT
            
            while (rs.next()) {
                Cliente cli = new Cliente();
                cli.setId(rs.getLong("id_cliente"));
                cli.setNome_completo(rs.getString("nome_completo"));
                cli.setCpf(rs.getString("cpf"));
                cli.setData_nascimento(rs.getDate("data_nascimento"));
                cli.setTelefone(rs.getString("telefone"));
                cli.setEmail(rs.getString("email"));
                cli.setEndereco(rs.getString("endereco"));
                cli.setBairro(rs.getString("bairro"));
                cli.setCidade(rs.getString("cidade"));
                cli.setData_cadastro(rs.getDate("data_cadastro"));
                
                lista.add(cli);
            }
            
            pstm.close();            
            return lista;
        }
        catch (SQLException ex) {
            System.out.println("Erro - SQL: " + ex);            
            return null;
        }         
    }    
}