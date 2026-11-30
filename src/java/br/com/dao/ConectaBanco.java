/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package br.com.dao;
import java.sql.*;

/**
 *
 * @author Juan
 */
public class ConectaBanco{
    
    public static Connection conectar() throws ClassNotFoundException{
        
        Connection conn = null;
        
        try{
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/adegaData", "root", "");// realiza a conexão a base de dados adegaData
        } catch( Exception ex){
            System.out.println("Erro de conexão: " + ex);
            //throw new RuntimeException(ex);
        }
        
        return conn;
        
    }
    
    
    
    
}
