<%-- 
    Document   : prod_cons_geral_lista
    Created on : 1 de dez. de 2026, 16:51:22
    Author     : Juan
--%>

<%@page import="br.com.dao.ProdutoDao"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="br.com.model.Produto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        
        <% 
            
            List<Produto> lista =  new ArrayList<Produto>();
            

            ProdutoDao pDao = new ProdutoDao();
            
            lista = pDao.selecionarGeral();
            

            if(!(lista.size() > 0)){
                out.println("Nenhum Produto Cadastro");
            }else { 

        %>
        
            <table>

                <tr>
                    <th>Id</th>
                    <th>Id Fornecedor</th>
                    <th>nome</th>
                    <th>categoria</th>
                    <th>quantidade</th>
                    <th>estoque mínimo</th>
                    <th>preco de custo</th>
                    <th>preco de venda</th>
                    <th>codigo de barras</th>
                    <th>status</th>

                </tr>

                <% 

                    for(Produto p : lista){

                %>
                    <tr>

                        <td><%= p.getId()%></td>
                        <td><%= p.getId_fornecedor()%></td>
                        <td><%= p.getNome()%></td>
                        <td><%= p.getCategoria()%></td>
                        <td><%= p.getQuantidade()%></td>
                        <td><%= p.getEstoque_minimo()%></td>
                        <td><%= p.getPreco_custo()%></td>
                        <td><%= p.getPreco_venda()%></td>
                        <td><%= p.getCodigo_barras()%></td>
                        <td><%= p.getStatus()%></td>



                    </tr>

                <%  }
                
                }
                
                
                
                %>
            
        </table>
        
        
    </body>
</html>
