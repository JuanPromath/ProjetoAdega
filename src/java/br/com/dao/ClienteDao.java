/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package br.com.dao;

import br.com.model.Cliente;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

/**
 *
 * @author Nicolas
 */
public class ClienteDao {
    
    
    public boolean adicionarCliente(Cliente c) throws ClassNotFoundException{
        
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
            return false;
        }
        
        
    }
    
    public boolean atualizarCliente(Cliente c) throws ClassNotFoundException{
        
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
    
    public Cliente selecionarPorId(Long id)throws ClassNotFoundException{
        
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar();
            String sql = "";
            
            PreparedStatement comando = conexao.prepareStatement(sql);
            comando.setLong(1, id);
            
            ResultSet rs = comando.executeQuery();
            
            Cliente p;
            
            if(rs.next()){
                p = new Cliente();

                
                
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
    
    public ArrayList<Cliente> selecionarGeral()throws ClassNotFoundException{
        
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar();
            String sql = "";
            
            PreparedStatement comando = conexao.prepareStatement(sql);
            
            ResultSet rs = comando.executeQuery();
            
            ArrayList<Cliente> produtos = new ArrayList<Cliente>();
            
            while(rs.next()){
                Cliente p = new Cliente();
                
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
