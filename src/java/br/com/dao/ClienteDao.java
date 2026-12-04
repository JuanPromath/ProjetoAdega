/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package br.com.dao;

import br.com.model.Cliente;
import java.sql.*;
import java.util.ArrayList;

/**
 *
 * @author angel
 */
public class ClienteDao {
    
    public boolean adicionarCliente(Cliente c) throws ClassNotFoundException {
        
        Connection conexao = null;
        
        try {
            
            conexao = ConectaBanco.conectar();
            String sql = "INSERT INTO cliente(nome_completo, cpf, data_nascimento, "
                    + "telefone, email, endereco, "
                    + "bairro, cidade, data_cadastro) values (?, ?, ?, ?, ?, ?, ?, ?, ?)";
            
            PreparedStatement comando = conexao.prepareStatement(sql);
            
            comando.setString(1, c.getNome_completo());
            comando.setString(2, c.getCpf());
            comando.setDate(3, c.getData_nascimento());
            comando.setString(4, c.getTelefone());
            comando.setString(5, c.getEmail());
            comando.setString(6, c.getEndereco());
            comando.setString(7, c.getBairro());
            comando.setString(8, c.getCidade());
            comando.setDate(9, c.getData_cadastro());
            
            comando.executeUpdate();
            comando.close();
            conexao.close();
            
            return true;
            
        } catch(SQLException ex) {
            System.out.println("ERRO - SQL: " + ex);
            return false;
        }
        
    }
    
    public boolean atualizarCliente(Cliente c) throws ClassNotFoundException {
        
        Connection conexao = null;
        
        try {
            
            conexao = ConectaBanco.conectar();
            String sql = "update cliente SET nome_completo = ?, cpf = ?, data_nascimento = ?, "
                    + "telefone = ?, email = ?, endereco = ?, "
                    + "bairro = ?, cidade = ?, data_cadastro = ? WHERE id = ? ";
            
            PreparedStatement comando = conexao.prepareStatement(sql);
            
            comando.setString(1, c.getNome_completo());
            comando.setString(2, c.getCpf());
            comando.setDate(3, c.getData_nascimento());
            comando.setString(4, c.getTelefone());
            comando.setString(5, c.getEmail());
            comando.setString(6, c.getEndereco());
            comando.setString(7, c.getBairro());
            comando.setString(8, c.getCidade());
            comando.setDate(9, c.getData_cadastro());
            comando.setLong(10, c.getId());
            
            comando.executeUpdate();
            comando.close();
            conexao.close();
            
            return true;
            
        } catch(SQLException ex) {
            System.out.println("ERRO - SQL: " + ex);
            throw new RuntimeException(ex);
            //return false;
        }
        
    }
    
    public boolean removerPorId(Long id) throws ClassNotFoundException {
        Connection conexao = null;
        
        try {
            conexao = ConectaBanco.conectar();
            String sql = "DELETE FROM cliente where id=?";
            
            PreparedStatement comando = conexao.prepareStatement(sql);
            comando.setLong(1, id);
            
            int resposta = comando.executeUpdate();
            
            comando.close();
            conexao.close();
            
            if(resposta == 1){
                return true;
            }
            return false;
            
        } catch (SQLException ex) {
            throw new RuntimeException(ex);
            //return false;
        }
    }
    
    public Cliente selecionarPorId(Long id) throws ClassNotFoundException {
        
        Connection conexao = null;
        
        try {
            conexao = ConectaBanco.conectar();
            String sql = "SELECT * FROM cliente where id=?";
            
            PreparedStatement comando = conexao.prepareStatement(sql);
            comando.setLong(1, id);
            
            ResultSet rs = comando.executeQuery();
            
            Cliente c;
            
            if(rs.next()){
                c = new Cliente();
                c.setId(rs.getLong("id"));
                c.setNome_completo(rs.getString("nome_completo"));
                c.setCpf(rs.getString("cpf"));
                c.setData_nascimento(rs.getDate("data_nascimento"));
                c.setTelefone(rs.getString("telefone"));
                c.setEmail(rs.getString("email"));
                c.setEndereco(rs.getString("endereco"));
                c.setBairro(rs.getString("bairro"));
                c.setCidade(rs.getString("cidade"));
                c.setData_cadastro(rs.getDate("data_cadastro"));
                
            } else {
                return null;
            }
            
            comando.close();
            rs.close();
            conexao.close();
            
            return c;
            
        } catch (SQLException ex) {
            throw new RuntimeException(ex);
            //return null;
        }
        
    }
    
    public ArrayList<Cliente> selecionarGeral() throws ClassNotFoundException {
        
        Connection conexao = null;
        
        try {
            conexao = ConectaBanco.conectar();
            String sql = "SELECT * FROM cliente";
            
            PreparedStatement comando = conexao.prepareStatement(sql);
            
            ResultSet rs = comando.executeQuery();
            
            ArrayList<Cliente> clientes = new ArrayList<Cliente>();
            
            while(rs.next()){
                Cliente c = new Cliente();
                c.setId(rs.getLong("id"));
                c.setNome_completo(rs.getString("nome_completo"));
                c.setCpf(rs.getString("cpf"));
                c.setData_nascimento(rs.getDate("data_nascimento"));
                c.setTelefone(rs.getString("telefone"));
                c.setEmail(rs.getString("email"));
                c.setEndereco(rs.getString("endereco"));
                c.setBairro(rs.getString("bairro"));
                c.setCidade(rs.getString("cidade"));
                c.setData_cadastro(rs.getDate("data_cadastro"));
                
                clientes.add(c);
            }
            
            comando.close();
            rs.close();
            conexao.close();
            
            return clientes;
            
        } catch (SQLException ex) {
            throw new RuntimeException(ex);
            //return null;
        }
        
    }
    
}
