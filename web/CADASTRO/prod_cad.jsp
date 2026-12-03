<%-- 
    Document   : prod_cad
    Created on : 29 de nov. de 2026, 10:22:19
    Author     : Juan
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
        <link href="../geral.css" rel="stylesheet" type="text/css"/>         
        
    </head>
    <body>
        <div class="container">
            <h2>Controle de Produtos (CRTL)</h2>
            <%
                request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"

                // Instância obj. / Entrada
                Produto p = new Produto();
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

                //SALVAR - GRAVAR
                ProdutoDao pDao = new ProdutoDao();

                if (pDao.adicionarProduto(p) == true){
                    out.println("<br> <b>Produto inserido com sucesso!!!</b> ");
                }else{
                    out.println("<br> <b>Produto NÃO cadastrado!</b> ");
                }

                // Saída / Processamento
                out.println("<br> <b>Identificador.....:</b> " + p.getCodigo_barras());
                out.println("<br> <b>Nome do Produto...:</b> " + p.getNome());
                out.println("<br> <b>Valor do Produto..:</b> " + p.getPreco_venda());
                out.println("<br> <b>Quantidade........:</b> " + p.getQuantidade());
                out.println("<br><br> <b>Valor Total.......:</b> " + (p.getPreco_venda() * p.getQuantidade()) );           
            %>
        </div>
    </body>
</html>

        
    </body>
</html>
