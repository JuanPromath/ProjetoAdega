/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package br.com.dao;

import br.com.model.Venda;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

/**
 *
 * @author Juan Pablo
 */
public class VendaDao {
    
     public boolean adicionarProduto(Venda v) throws ClassNotFoundException{
        
        Connection conexao = null;
        
        try{
            
            conexao = ConectaBanco.conectar();
            String sql = "INSERT INTO venda(id_fornecedor, id_cliente, id_produto, preco_venda, quantidade, preco_total) values (?, ?, ?, ?, ?, ?)";
            
            PreparedStatement comando = conexao.prepareStatement(sql);
            
            comando.setLong(1, v.getId_fornecedor());
            comando.setLong(2, v.getId_cliente());
            comando.setLong(3, v.getId_produto());
            comando.setInt(5, v.getQuantidade());
            comando.setDouble(4, v.getPreco_venda());
            comando.setDouble(6, v.getPreco_total());
            
            
            comando.executeUpdate();
            comando.close();
            conexao.close();
            
            return true;
            
            
        } catch(SQLException ex){
            System.out.println("ERRO - SQL: " + ex);
            return false;
        }
        
        
    }
    
}
