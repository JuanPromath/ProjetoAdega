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
        <!-- Bootstrap 5 CSS via CDN -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            .btn-purple {
                background-color: #c084fc;
                color: #18092b;
                font-weight: 700;
            }
            .btn-purple:hover {
                background-color: #a855f7;
                color: #ffffff;
            }
        </style>
             
    </head>
    <body class="min-vh-100 d-flex justify-content-center align-items-center p-3" style="background-color: #0b0f19;">
 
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
    %>
            <div class="card shadow-lg p-4 text-center" style="max-width: 420px; width: 100%; background-color: #192231; border-color: #232d3f;">
                <h4 class="text-white fw-bold mb-3">Produto alterado com sucesso!</h4>
                <p class="text-secondary small mb-4">As informações foram atualizadas na base de dados.</p>
                <a href="index.html" class="btn btn-purple w-100 py-2">OK</a>
            </div>
    <%
        }else{
    %>
            <div class="card shadow-lg p-4 text-center" style="max-width: 420px; width: 100%; background-color: #192231; border-color: #232d3f;">
                <h4 class="text-danger fw-bold mb-3">Erro ao alterar Produto!</h4>
                <p class="text-secondary small mb-4">Não foi possível atualizar o registro.</p>
                <a href="index.html" class="btn btn-outline-secondary w-100 py-2">Voltar</a>
            </div>
        <% } %>         
            
        
    </body>
</html>
