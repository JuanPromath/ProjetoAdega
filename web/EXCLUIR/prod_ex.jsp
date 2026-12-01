<%-- 
    Document   : prod_ex
    Created on : 28 de nov. de 2026, 23:04:02
    Author     : angel
--%>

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
           
            Long id = Long.parseLong(request.getParameter("id_produto"));
            
            ProdutoDao pDao = new ProdutoDao();
            
            if(pDao.removerPorId(id)){
                out.println("produto removido com sucesso!!!");
            }else{
                out.println("produto inexistente!");
            }
            
            
        %>
        
        
    </body>
</html>
