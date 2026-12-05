<%-- 
    Document   : forn cad
    Created on : 3 de dez. de 2026, 22:32:14
    Author     : Juan Pablo
--%>

<%@page import="br.com.model.Produto"%>
<%@page import="br.com.dao.ProdutoDao"%>
<%@page import="br.com.dao.VendaDao"%>
<%@page import="br.com.model.Venda"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Status do Cadastro</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="../../cadastro.css" rel="stylesheet">
    </head>
    <body class="min-vh-100 d-flex justify-content-center align-items-center p-3" style="background-color: #0b0f19;">

        <div class="card shadow-lg p-3 p-md-4" style="max-width: 520px; width: 100%; background-color: #1e293b; border-color: #475569;">
            <div class="card-body">
                
                <%
                    request.setCharacterEncoding("UTF-8"); // Encoding "UTF-8"

                    Venda v = new Venda();
                    v.setId_cliente(Long.parseLong(request.getParameter("id_cliente")));
                    v.setId_produto(Long.parseLong(request.getParameter("id_produto")));
                    v.setQuantidade(Integer.parseInt(request.getParameter("quantidade")));
                    v.setPreco_venda(Double.parseDouble(request.getParameter("preco_venda")));
                    v.setPreco_total(v.getQuantidade() * v.getPreco_venda());
                    
                    ProdutoDao pDao = new ProdutoDao();
                    
                    Produto p = pDao.selecionarPorId(v.getId_produto());
                    
                    v.setId_fornecedor(p.getId_fornecedor());
                    
                    VendaDao vDao = new VendaDao();
                    
                    if(v.getQuantidade() > p.getQuantidade()){
                        out.println("<h4 class='text-danger text-center fw-bold mb-3'>Venda NÃO realizada! Estoque excedido</h4>");
                    }else if(vDao.adicionarProduto(v) == true){
                        p.setQuantidade(p.getQuantidade() - v.getQuantidade());
                        pDao.atualizarProduto(p);
                        out.println("<h4 class='text-white text-center fw-bold mb-3'>Venda realizada com sucesso!!!</h4>");
                    }else{
                        out.println("<h4 class='text-danger text-center fw-bold mb-3'>Venda NÂO realizada!</h4>");
                    }

        
                %>

                <div class="bg-dark p-3 rounded text-white small mb-4 border border-secondary">
                    <p class="mb-1"><b>ID Cliente...:</b> <%= v.getId_cliente() %></p>
                    <p class="mb-1"><b>ID Fornecedor...:</b> <%= v.getId_fornecedor() %></p>
                    <p class="mb-1"><b>ID Produto.............:</b> <%= v.getId_produto() %></p>
                    <p class="mb-1"><b>Preco Venda:</b> <%= v.getPreco_venda() %></p>
                    <p class="mb-1"><b>Quantidade........:</b> <%= v.getQuantidade() %></p>
                    <p class="mb-1"><b>Preco_total..........:</b> <%= v.getPreco_total() %></p>
                </div>

                <div class="d-flex gap-2">
                    <a href="index.html" class="btn btn-purple flex-grow-1 py-2">Nova Venda</a>
                    <a href="../../index.html" class="btn btn-outline-secondary flex-grow-1 py-2">Menu Principal</a>
                </div>

            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
        
        
    </body>
</html>