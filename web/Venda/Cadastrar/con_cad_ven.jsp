<%-- 
    Document   : con_cad_ven
    Created on : 5 de dez. de 2026, 13:20:09
    Author     : Juan Pablo
--%>

<%@page import="br.com.model.Cliente"%>
<%@page import="br.com.dao.ProdutoDao"%>

<%@page import="br.com.model.Produto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Confirmar venda</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <<link rel="stylesheet" href="../../geralMain.css"/>
    </head>
    <body class="min-vh-100 d-flex justify-content-center align-items-center p-3" style="background-color: #0b0f19;">
        
        <% 
        String status = "";
        int quantidade = Integer.parseInt(request.getParameter("quantidade"));
        double preco_venda = Double.parseDouble(request.getParameter("preco_venda"));
        
        ProdutoDao pDao = new ProdutoDao();
        
        
        Long idProduto = Long.parseLong(request.getParameter("id_produto"));
        Long idCliente = Long.parseLong(request.getParameter("id_cliente"));
        
        Produto p = pDao.selecionarPorId(idProduto);
        
        
        if(p == null){
            status = "nao_encontrado";
        }else if(quantidade > p.getQuantidade()){
            status = "estoque_negativo";
        }else if(p.getQuantidade() - quantidade <= p.getEstoque_minimo()){
            status = "estoque_minimo";
        }
        
        
        if(status.equals("nao_encontrado")) { %>
        
            <div class="card shadow-lg p-4 text-center" style="max-width: 400px; width: 100%; background-color: #1e293b; border-color: #475569;">
                <h4 class="text-danger fw-bold mb-3">Produto ou Cliente não encontrado!</h4>
                <p class="text-secondary small mb-4">O ID informado não existe na base de dados.</p>
                <a href="index.html" class="btn btn-purple">Tentar Novamente</a>
            </div> 
        <% } else { %> 
        
            <!-- Container do Card -->
            <div class="card shadow-lg p-3 p-md-4" style="max-width: 680px; width: 100%; background-color: #1e293b; border-color: #475569;">
                <div class="card-body">

                    <h2 class="title-underline text-center h4 fw-bold text-white mb-4">Lançamento de Venda</h2>
                    
                    <%if(status.equals("estoque_negativo")) {%> 
                        <h4 class='text-danger text-center fw-bold mb-3'>Quantidade excedeu o estoque: <%= p.getQuantidade() %>!!!</h4>
                    
                    <% } else if(status.equals("estoque_minimo")){ %> 
                        
                        <h4 class='text-warning text-center fw-bold mb-3'>Quantidade abaixo do estoque minimo: <%= p.getEstoque_minimo()%> tem certeza de prosseguir com a ação?</h4>
                    
                    <% } %>

                    <!-- Formulário padrão enviando diretamente para o JSP -->
                    <form action="cad_ven.jsp" method="post">
                        <div class="row g-3">


                            <!-- ID Produto -->
                            <div class="col-md-12">
                                <label for="id_produto" class="form-label text-secondary small">ID do Produto:</label>
                                <input type="number" class="form-control bg-dark text-white border-secondary" value="<%=p.getId() %>" id="id_produto" name="id_produto" required>
                            </div>

                            <!-- ID Cliente-->
                            <div class="col-md-12">
                                <label for="id_cliente" class="form-label text-secondary small">ID do Cliente:</label>
                                <input type="number" class="form-control bg-dark text-white border-secondary" value="<%=idCliente %>" id="id_cliente" name="id_cliente" required>
                            </div>

                            <!-- Quantidade vendida -->
                            <div class="col-md-6">
                                <label for="quantidade" class="form-label text-secondary small">Quantidade :</label>
                                <input type="number" class="form-control bg-dark text-white border-secondary" id="quantidade" value="<%=quantidade%>" name="quantidade" min="0" required>
                            </div>

                            <!--Preço de Venda -->

                            <div class="col-md-6">
                                <label for="preco_venda" class="form-label text-secondary small">Preço de Venda (R$):</label>
                                <input type="number" step="0.01" class="form-control bg-dark text-white border-secondary" id="preco_venda" 
                                       value="<%=preco_venda%>" name="preco_venda" required>
                            </div>
                            
                            <div class="col-md-12">
                                <h4 class='text-white text-center fw-bold mb-3'>preço total(R$): <%=quantidade * preco_venda%></h4>
                            </div>

                            <!-- Grupo de Botões -->
                            <div class="col-12 d-flex gap-3 mt-4">
                                <button type="submit" class="btn btn-purple flex-grow-1 py-2">Vender Produto</button>
                                <button type="reset" class="btn btn-outline-secondary flex-grow-1 py-2">Limpar</button>
                            </div>

                        </div>
                    </form>

                    <div class="text-center mt-4">
                        <a href="../../index.html" class="text-decoration-none text-secondary small">← Voltar ao Menu Principal</a>
                    </div>

                </div>
            </div>
        
        <% } %>
        
        
        
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
