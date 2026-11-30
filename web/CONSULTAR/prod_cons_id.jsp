<%-- 
    Document   : prod_cons_id
    Created on : 28 de nov. de 2026, 23:08:08
    Author     : angel
--%>

<%@page import="br.com.dao.ProdutoDao"%>
<%@page import="br.com.model.Produto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Seleção por id</title>
    </head>
    <body>
        
        <% 
        
            Long id = Long.parseLong(request.getParameter("id_produto"));
            
            Produto p = new Produto();
            
            ProdutoDao pDao = new ProdutoDao();
            p = pDao.selecionarPorId(id);
            
            if(p != null){%>
                <!-- mostrar informações do produto aqui!!!!!-->
                <p>produto encontrado: <%=p.getNome()%></p>
                
            <%}else {%>
            
                <p>produto não encontrado!</p>
                
            <%}
                


        
        %>
        
    </body>
</html>
