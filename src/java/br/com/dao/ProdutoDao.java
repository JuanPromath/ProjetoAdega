/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package br.com.dao;

import br.com.model.Produto;
import java.sql.*;
/**
 *
 * @author Juan
 */
public class ProdutoDao {
    
    
    public boolean adicionarProduto(Produto p) throws ClassNotFoundException{
        
        Connection conexao = null;
        
        try{
            
            conexao = ConectaBanco.conectar();
            String sql = "INSERT INTO produto(id_fornecedor, codigo_barras, nome, "
                    + "categoria, quantidade, estoque_minimo, "
                    + "preco_custo, preco_venda, status) values (?, ?, ?, ?, ?, ?, ?, ?, ?)";
            
            PreparedStatement comando = conexao.prepareStatement(sql);
            
            comando.setLong(1, p.getId_fornecedor());
            comando.setString(2, p.getCodigo_barras());
            comando.setString(3, p.getNome());
            comando.setString(4, p.getCategoria());
            comando.setInt(5, p.getQuantidade());
            comando.setInt(6, p.getEstoque_minimo());
            comando.setDouble(7, p.getPreco_custo());
            comando.setDouble(8, p.getPreco_venda());
            comando.setString(9, p.getStatus());
            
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
