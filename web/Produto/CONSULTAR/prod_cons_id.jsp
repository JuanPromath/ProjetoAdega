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
        <title>Detalhes do Produto</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <!-- Referência ao arquivo geral.css localizado na raiz das Web Pages -->
        <link href="../../feedback.css" rel="stylesheet" type="text/css"/>        
    </head>
    <body class="min-vh-100 d-flex justify-content-center align-items-center p-3" style="background-color: #0b0f19;">
  
         
            <%
                request.setCharacterEncoding("UTF-8");

                Long id = Long.parseLong(request.getParameter("id_produto"));
                
                Produto p = new Produto();
                ProdutoDao pDao = new ProdutoDao();
                p = pDao.selecionarPorId(id);
                
                if (p != null) {
            %>
                <div class="card shadow-lg p-3 p-md-4" style="max-width: 580px; width: 100%; background-color: #1e293b; border-color: #475569;">
                    <div class="card-body">            
                        
                        <h2 class="title-underline text-center h4 fw-bold text-white mb-4">Dados do Produto</h2>
                        
                        <div class="bg-dark p-3 rounded border border-secondary text-white mb-4">
                            <p class="mb-2"><b>Nome...:</b> <%= p.getNome() %></p>
                            <p class="mb-2"><b>Código de Barras:</b> <%= p.getCodigo_barras() %></p>
                            <p class="mb-2"><b>Categoria.......:</b> <%= p.getCategoria() %></p>
                            <p class="mb-2"><b>Quantidade......:</b> <%= p.getQuantidade() %></p>
                            <p class="mb-2"><b>Estoque Mínimo..:</b> <%= p.getEstoque_minimo() %></p>
                            <p class="mb-2"><b>Preco Custo.....:</b> <%= p.getPreco_custo() %></p>
                            <p class="mb-2"><b>Preco Venda.....:</b> <%= p.getPreco_venda() %></p>
                            <p class="mb-0"><b>Status..........:</b> <%= p.getStatus() %></p>
                        </div>

                        <div class="d-flex gap-2">
                            <a href="../CONSULTAR/" class="btn btn-purple flex-grow-1 py-2">Nova Consulta</a>
                            <a href="../../index.html" class="btn btn-outline-secondary flex-grow-1 py-2">Menu Principal</a>
                        </div>
                    </div>
                </div>
                <% } else { %>
                    <div class="card shadow-lg p-4 text-center" style="max-width: 400px; width: 100%; background-color: #1e293b; border-color: #475569;">
                        <h4 class="text-danger fw-bold mb-3">Produto não encontrado!</h4>
                        <p class="text-secondary small mb-4">O ID informado não existe na base de dados.</p>
                        <a href="../CONSULTAR/" class="btn btn-purple">Tentar Novamente</a>
                    </div>
                <% } %>
            
        
    </body>
</html>
