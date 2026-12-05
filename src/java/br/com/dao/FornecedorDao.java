/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package br.com.dao;

import br.com.model.Fornecedor;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.sql.Date;

/**
 *
 * @author Luidge
 */
public class FornecedorDao {
    public boolean adicionarFornecedor(Fornecedor f) throws ClassNotFoundException{
        
        Connection conexao = null;
        
        try{
            
            conexao = ConectaBanco.conectar();
            String sql = "insert into fornecedor ( razao_social, nome_fantasia,cnpj,telefone, email,endereco,cidade,data_cadastro,bairro)"
                    + "VALUES(?,?,?,?,?,?,?,?,?)";
            
            PreparedStatement comando = conexao.prepareStatement(sql);
            comando.setString(1, f.getRazao_social());
            comando.setString(2,f.getNome_fantasia());
            comando.setString(3,f.getCnpj());
            comando.setString(4, f.getTelefone());
            comando.setString(5, f.getEmail());
            comando.setString(6, f.getEndereco());
            comando.setString(7, f.getCidade());
            comando.setDate(8, (Date)f.getData_cadastro());
            comando.setString(9, f.getBairro());
            
            
            comando.executeUpdate();
            comando.close();
            conexao.close();
            
            return true;
            
            
        } catch(SQLException ex){
            System.out.println("ERRO - SQL: " + ex);
            throw new RuntimeException(ex);
            //return false;
        }
        
        
    }
    
    public boolean atualizarFornecedor(Fornecedor f) throws ClassNotFoundException{
        
        Connection conexao = null;
        
        try{
            
            conexao = ConectaBanco.conectar();
            String sql = "UPDATE fornecedor set razao_social = ?, nome_fantasia = ?, cnpj = ?,telefone = ?, email = ?"
                    + ",endereco = ?, cidade = ?,data_cadastro = ?, bairro = ? where id_fornecedor = ?";
           
            
            PreparedStatement comando = conexao.prepareStatement(sql);
            
            comando.setString(1, f.getRazao_social());
            comando.setString(2, f.getNome_fantasia());
            comando.setString(3, f.getCnpj());
            comando.setString(4, f.getTelefone());
            comando.setString(5, f.getEmail());
            comando.setString(6, f.getEndereco());
            comando.setString(7, f.getCidade());
            comando.setDate(8, new java.sql.Date(f.getData_cadastro().getTime()));
            comando.setString(9, f.getBairro());
            comando.setLong(10, f.getId());
            
            comando.executeUpdate();
            comando.close();
            conexao.close();
            
            return true;
            
            
        } catch(SQLException ex){
            System.out.println("ERRO - SQL: " + ex);
            throw new RuntimeException(ex);
            //return false;
        }
        
        
    }
    
    public boolean removerPorId(Long id) throws ClassNotFoundException{
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar();
            String sql = "DELETE FROM fornecedor where id_fornecedor = ?";
            
            PreparedStatement comando = conexao.prepareStatement(sql);
            comando.setLong(1, id);
            
            
            int resposta = comando.executeUpdate();
          
            
            comando.close();
            conexao.close();
            
            if(resposta == 1){
                return true;
            }
            return false;

            
            
        }catch ( SQLException ex){
            
            throw new RuntimeException(ex);// lança uma exceção que aparece no navegador caso ocorra um erro sql.
            //return false;
        }
    }
    
    public Fornecedor selecionarPorId(Long id)throws ClassNotFoundException{
        
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar();
            String sql = "SELECT * FROM fornecedor where id_fornecedor = ?";
            
            PreparedStatement comando = conexao.prepareStatement(sql);
            comando.setLong(1, id);
            
            ResultSet rs = comando.executeQuery();
            
            Fornecedor f;
            
            if(rs.next()){
                f = new Fornecedor();
                f.setId(rs.getLong("id_fornecedor"));
                f.setRazao_social(rs.getString("razao_social"));
                f.setNome_fantasia(rs.getString("nome_fantasia"));
                f.setCnpj(rs.getString("cnpj"));
                f.setTelefone(rs.getString("telefone"));
                f.setEmail(rs.getString("email"));
                f.setEndereco(rs.getString("endereco"));
                f.setBairro(rs.getString("bairro"));
                f.setCidade(rs.getString("cidade"));
                f.setData_cadastro(rs.getDate("data_cadastro"));
                
                
            }else{
                return null;
            }
            
            comando.close();
            rs.close();
            conexao.close();
            
            return f;
            
            
        }catch ( SQLException ex){
            
            throw new RuntimeException(ex);// lança uma exceção que aparece no navegador caso ocorra um erro sql.
            //return null;
        }
        
    }
    
    public ArrayList<Fornecedor> selecionarGeral()throws ClassNotFoundException{
        
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar();
            String sql = "SELECT * FROM fornecedor";
            
            PreparedStatement comando = conexao.prepareStatement(sql);
            
            ResultSet rs = comando.executeQuery();
            
            ArrayList<Fornecedor> fornecedores = new ArrayList<Fornecedor>();
            
            while(rs.next()){
                Fornecedor f = new Fornecedor();
                
                f.setId(rs.getLong("id_fornecedor"));
                f.setRazao_social(rs.getString("razao_social"));
                f.setNome_fantasia(rs.getString("nome_fantasia"));
                f.setCnpj(rs.getString("cnpj"));
                f.setTelefone(rs.getString("telefone"));
                f.setEmail(rs.getString("email"));
                f.setEndereco(rs.getString("endereco"));
                f.setBairro(rs.getString("bairro"));
                f.setCidade(rs.getString("cidade"));
                f.setData_cadastro(rs.getDate("data_cadastro"));
                
                fornecedores.add(f);
                
            }
            
            comando.close();
            rs.close();
            conexao.close();
            
            return fornecedores;
            
            
        }catch ( SQLException ex){
            
            throw new RuntimeException(ex);// lança uma exceção que aparece no navegador caso ocorra um erro sql.
            //return null;
        }
        
    }
}
