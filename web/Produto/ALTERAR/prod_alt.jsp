<%-- 
    Document   : prod_alt
    Created on : 28 de nov. de 2026, 23:06:47
    Author     : angel
--%>


<%@page import="br.com.dao.ProdutoDao"%>
<%@page import="br.com.model.Produto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>alterar produto</title>
        
        <link href="https://fonts.googleapis.com/css2?family=Roboto" rel="stylesheet">
        <!-- Referência ao arquivo geral.css localizado na raiz das Web Pages -->
        <link href="${pageContext.request.contextPath}/geral.css" rel="stylesheet" type="text/css"/>         
    </head>
    <body>
        <div class="container">
            <h2>alterar produto (ALTERAR)</h2>
            <%
                request.setCharacterEncoding("UTF-8");

                // Instância do objeto Produto e captura de parâmetros
                Produto p = new Produto();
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

                // Execução do DAO
                ProdutoDao pDao = new ProdutoDao();

                if (pDao.atualizarProduto(p) == true){
                    out.println("<br> <b>Produto Atualizado com sucesso!!!</b> ");
                }else{
                    out.println("<br> <b>Produto NÃO atualizado!</b> ");
                }

                // Saída dos dados formatada
                out.println("<br> <b>Identificador.....:</b> " + p.getId());
                out.println("<br> <b>Código de Barras..:</b> " + p.getCodigo_barras());
                out.println("<br> <b>Nome do Produto...:</b> " + p.getNome());
                out.println("<br> <b>Valor do Produto..:</b> " + p.getPreco_venda());
                out.println("<br> <b>Quantidade........:</b> " + p.getQuantidade());
                out.println("<br><br> <b>Valor Total.......:</b> " + (p.getPreco_venda() * p.getQuantidade()) );           
            %>
        </div>
    </body>
</html>
