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
            String sql = "insert into fornecedores ( razao_social, nome_fantasia,cnpj,telefone, email,endereco,cidade,data_cadastro,status_ativo)"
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
            comando.setBoolean(9, f.isStatus());
            
            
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
            String sql = "";
            
            PreparedStatement comando = conexao.prepareStatement(sql);
            
            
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
            String sql = "";
            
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
            String sql = "";
            
            PreparedStatement comando = conexao.prepareStatement(sql);
            comando.setLong(1, id);
            
            ResultSet rs = comando.executeQuery();
            
            Fornecedor p;
            
            if(rs.next()){
                p = new Fornecedor();

                
                
            }else{
                return null;
            }
            
            comando.close();
            rs.close();
            conexao.close();
            
            return p;
            
            
        }catch ( SQLException ex){
            
            throw new RuntimeException(ex);// lança uma exceção que aparece no navegador caso ocorra um erro sql.
            //return null;
        }
        
    }
    
    public ArrayList<Fornecedor> selecionarGeral()throws ClassNotFoundException{
        
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar();
            String sql = "";
            
            PreparedStatement comando = conexao.prepareStatement(sql);
            
            ResultSet rs = comando.executeQuery();
            
            ArrayList<Fornecedor> produtos = new ArrayList<Fornecedor>();
            
            while(rs.next()){
                Fornecedor p = new Fornecedor();
                
                produtos.add(p);
                
            }
            
            comando.close();
            rs.close();
            conexao.close();
            
            return produtos;
            
            
        }catch ( SQLException ex){
            
            throw new RuntimeException(ex);// lança uma exceção que aparece no navegador caso ocorra um erro sql.
            //return null;
        }
        
    }
}
