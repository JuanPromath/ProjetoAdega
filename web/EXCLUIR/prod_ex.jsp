<%-- 
    Document   : prod_ex
    Created on : 28 de nov. de 2026, 23:04:02
    Author     : angel
--%>

<%@page import="br.com.dao.ProdutoDao"%>
<%@page import="br.com.model.Produto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Web App DELL</title>
        
        <link href="https://fonts.googleapis.com/css2?family=Roboto" rel="stylesheet">
        <!-- Referência ao arquivo geral.css localizado na raiz das Web Pages -->
        <link href="geral.css" rel="stylesheet" type="text/css"/>  
                 
    </head>
    <body>
        <div class="container">
            <h2>Controle de Produtos (EXCLUIR)</h2>
            <%
                request.setCharacterEncoding("UTF-8");

                Long id = Long.parseLong(request.getParameter("id_produto"));

                ProdutoDao pDao = new ProdutoDao();
                Produto p = pDao.selecionarPorId(id);

                if (pDao.removerPorId(id)) {
                    out.println("<br> <b>Produto removido com sucesso!!!</b> ");
                    if (p != null) {
                        out.println("<br> <b>Nome do Produto...:</b> " + p.getNome());
                    }
                } else {
                    out.println("<br> <b>Produto inexistente!</b> ");
                }
            %>
        </div>
    </body>
</html>
