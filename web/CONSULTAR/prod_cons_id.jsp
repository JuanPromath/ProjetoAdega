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
        <title>Web App DELL</title>
        
        <link href="https://fonts.googleapis.com/css2?family=Roboto" rel="stylesheet">
        <!-- Referência ao arquivo geral.css localizado na raiz das Web Pages -->
        <link href="geral.css" rel="stylesheet" type="text/css"/>        
    </head>
    <body>
        <div class="container">
            <h2>Controle de Produtos (CONSULTAR)</h2>
            <%
                request.setCharacterEncoding("UTF-8");

                Long id = Long.parseLong(request.getParameter("id_produto"));
                
                Produto p = new Produto();
                ProdutoDao pDao = new ProdutoDao();
                p = pDao.selecionarPorId(id);
                
                if (p != null) {
                    out.println("<br> <b>Produto encontrado com sucesso!!!</b> ");
                    out.println("<br> <b>Identificador.....:</b> " + p.getId());
                    out.println("<br> <b>Código de Barras..:</b> " + p.getCodigo_barras());
                    out.println("<br> <b>Nome do Produto...:</b> " + p.getNome());
                    out.println("<br> <b>Categoria.........:</b> " + p.getCategoria());
                    out.println("<br> <b>Valor do Produto..:</b> " + p.getPreco_venda());
                    out.println("<br> <b>Quantidade........:</b> " + p.getQuantidade());
                    out.println("<br> <b>Status............:</b> " + p.getStatus());
                    out.println("<br><br> <b>Valor Total.......:</b> " + (p.getPreco_venda() * p.getQuantidade()) );
                } else {
                    out.println("<br> <b>Produto NÃO encontrado!</b> ");
                }
            %>
        </div>
    </body>
</html>
