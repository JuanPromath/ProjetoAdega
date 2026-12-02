/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package br.com.dao;

import br.com.model.Produto;
import java.sql.*;
import java.util.ArrayList;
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
    
        public boolean atualizarProduto(Produto p) throws ClassNotFoundException{
        
        Connection conexao = null;
        
        try{
            
            conexao = ConectaBanco.conectar();
            String sql = "update produto SET id_fornecedor = ?, codigo_barras = ?, nome = ?, categoria = ?, quantidade = ?, estoque_minimo = ?, "
                    + "preco_custo = ?, preco_venda = ?, status = ? WHERE id = ? ";
            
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
            comando.setLong(10, p.getId());
            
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
            String sql = "DELETE FROM produto where id=?";
            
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
    
    public Produto selecionarPorId(Long id)throws ClassNotFoundException{
        
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar();
            String sql = "SELECT * FROM produto where id=?";
            
            PreparedStatement comando = conexao.prepareStatement(sql);
            comando.setLong(1, id);
            
            ResultSet rs = comando.executeQuery();
            
            Produto p;
            
            if(rs.next()){
                p = new Produto();
                p.setId(rs.getLong("id"));
                p.setId_fornecedor(rs.getLong("id_fornecedor"));
                p.setCodigo_barras(rs.getString("codigo_barras"));
                p.setNome(rs.getString("nome"));
                p.setCategoria(rs.getString("categoria"));
                p.setQuantidade(rs.getInt("quantidade"));
                p.setEstoque_minimo(rs.getInt("estoque_minimo"));
                p.setPreco_custo(rs.getDouble("preco_custo"));
                p.setPreco_venda(rs.getDouble("preco_venda"));
                p.setStatus(rs.getString("status"));
                
                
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
    
    public ArrayList<Produto> selecionarGeral()throws ClassNotFoundException{
        
        Connection conexao = null;
        
        try{
            conexao = ConectaBanco.conectar();
            String sql = "SELECT * FROM produto";
            
            PreparedStatement comando = conexao.prepareStatement(sql);
            
            ResultSet rs = comando.executeQuery();
            
            ArrayList<Produto> produtos = new ArrayList<Produto>();
            
            while(rs.next()){
                Produto p = new Produto();
                p.setId(rs.getLong("id"));
                p.setId_fornecedor(rs.getLong("id_fornecedor"));
                p.setCodigo_barras(rs.getString("codigo_barras"));
                p.setNome(rs.getString("nome"));
                p.setCategoria(rs.getString("categoria"));
                p.setQuantidade(rs.getInt("quantidade"));
                p.setEstoque_minimo(rs.getInt("estoque_minimo"));
                p.setPreco_custo(rs.getDouble("preco_custo"));
                p.setPreco_venda(rs.getDouble("preco_venda"));
                p.setStatus(rs.getString("status"));
                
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
