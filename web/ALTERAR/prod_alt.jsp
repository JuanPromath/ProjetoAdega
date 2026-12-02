<%-- 
    Document   : prod_alt
    Created on : 28 de nov. de 2026, 23:06:47
    Author     : angel
--%>

<%@page import="br.com.model.Produto"%>
<%@page import="br.com.dao.ProdutoDao"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        
        <% 
        
            Produto p =  new Produto();
            p.setId(Long.parseLong(request.getParameter("id_produto")));
            p.setId_fornecedor(Long.parseLong(request.getParameter("id_fornecedor")));
            p.setCodigo_barras(request.getParameter("codigo_barras"));
            p.setNome(request.getParameter("nome_produto"));
            p.setCategoria(request.getParameter("categoria"));
            p.setQuantidade(Integer.parseInt(request.getParameter("quantidade_estoque")));
            p.setEstoque_minimo(Integer.parseInt(request.getParameter("estoque_minimo")));
            p.setPreco_custo(Double.parseDouble(request.getParameter("preco_custo")));
            p.setPreco_venda(Double.parseDouble(request.getParameter("preco_venda")));

            String status;

            if(request.getParameter("status_ativo").equals("1")){
                status = "Ativo";
            }else{
                status = "Inativo";
            }

            p.setStatus(status);

            ProdutoDao pDao = new ProdutoDao();
            if(pDao.atualizarProduto(p)){%> 
                <br><p> produto Atualizado com sucesso!</p>
            <%} else{%>
                <br><p> produto não atualizado!</p>
            <%

            }
           

        
        
        %>
        
        
    </body>
</html>
