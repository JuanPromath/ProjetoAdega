<%-- 
    Document   : prod_cons_id_alt
    Created on : 28 de nov. de 2026, 23:06:12
    Author     : Juan Pablo
--%>

<%@page import="br.com.model.Produto"%>
<%@page import="br.com.dao.ProdutoDao"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Editar Produto</title>
        <!-- Bootstrap 5 CSS via CDN -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="../../geralMain.css" rel="stylesheet" type="text/css"/>
    </head>
    <body class="min-vh-100 d-flex justify-content-center align-items-center p-3" style="background-color: #0b0f19;">
        
        <% 
        
            long id = Long.parseLong(request.getParameter("id_produto"));
            
            ProdutoDao pDao = new ProdutoDao();
            
            Produto p = new Produto();
            
            p = pDao.selecionarPorId(id);
            
            request.setAttribute("p", p);
            
            if(p != null){%>
                
                <!-- Container do Card -->
                <div class="card shadow-lg p-3 p-md-4" style="max-width: 680px; width: 100%; background-color: #1e293b; border-color: #475569;">
                    <div class="card-body">

                        <h2 class="title-underline text-center h4 fw-bold text-white mb-4">Editar Produto</h2>

                        <form action="prod_alt.jsp" method="post">
                            <p>
                                <input type="number" name="id_produto" hidden value="${p.id}">
                            </p>
                            <div class="row g-3">

                                <!-- ID Fornecedor e Código de Barras -->
                                <div class="col-md-6">
                                    <label for="id_fornecedor" class="form-label text-secondary small">ID do Fornecedor (FK):</label>
                                    <input type="number" class="form-control bg-dark text-white border-secondary" value="<%=p.getId() %>" id="id_fornecedor" name="id_fornecedor" required>
                                </div>

                                <div class="col-md-6">
                                    <label for="codigo_barras" class="form-label text-secondary small">Código de Barras (EAN):</label>
                                    <input type="text" class="form-control bg-dark text-white border-secondary" id="codigo_barras" name="codigo_barras" maxlength="30" 
                                    value="<%=p.getCodigo_barras() %>"required>
                                </div>

                                <!-- Nome do Produto -->
                                <div class="col-12">
                                    <label for="nome_produto" class="form-label text-secondary small">Nome do Produto:</label>
                                    <input type="text" class="form-control bg-dark text-white border-secondary" id="nome_produto" name="nome_produto" 
                                    maxlength="100" value="<%=p.getNome() %>" required>
                                </div>

                                <!-- Categoria e Status -->
                                <div class="col-md-6">
                                    <label for="categoria" class="form-label text-secondary small">Categoria:</label>
                                    <select class="form-select bg-dark text-white border-secondary" id="categoria" name="categoria" required>
                                        <option value="">Selecione...</option>
                                        <option value="Vinhos" <% if(p.getCategoria().equals("Vinhos")){%> selected<%}%>>Vinhos</option>
                                        <option value="Cervejas" <% if(p.getCategoria().equals("Cervejas")){%> selected<%}%>>Cervejas</option>
                                        <option value="Destilados" <% if(p.getCategoria().equals("Destilados")){%> selected<%}%>>Destilados</option>
                                        <option value="Gelo" <% if(p.getCategoria().equals("Gelo")){%> selected<%}%>>Gelo</option>
                                        <option value="Sem Álcool" <% if(p.getCategoria().equals("Sem Álcool")){%> selected<%}%>>Sem Álcool</option>
                                    </select>
                                </div>

                                <div class="col-md-6">
                                    <label for="status_ativo" class="form-label text-secondary small">Status:</label>
                                    <select class="form-select bg-dark text-white border-secondary" id="status_ativo" name="status_ativo" required>
                                        <option value="1" <% if(p.getStatus().equals("Ativo")){%> selected<%}%>>1 - Ativo</option>
                                        <option value="0" <% if(p.getStatus().equals("Inativo")){%> selected<%}%>>0 - Inativo</option>
                                    </select>
                                </div>

                                <!-- Quantidade em Estoque e Estoque Mínimo -->
                                <div class="col-md-6">
                                    <label for="quantidade_estoque" class="form-label text-secondary small">Quantidade em Estoque:</label>
                                    <input type="number" class="form-control bg-dark text-white border-secondary" id="quantidade_estoque" 
                                           name="quantidade_estoque" min="0" value="<%=p.getQuantidade()%>" required>
                                </div>

                                <div class="col-md-6">
                                    <label for="estoque_minimo" class="form-label text-secondary small">Estoque Mínimo:</label>
                                    <input type="number" class="form-control bg-dark text-white border-secondary" 
                                           id="estoque_minimo" name="estoque_minimo" min="0" value="<%=p.getEstoque_minimo()%>" required>
                                </div>

                                <!-- Preço de Custo e Preço de Venda -->
                                <div class="col-md-6">
                                    <label for="preco_custo" class="form-label text-secondary small">Preço de Custo (R$):</label>
                                    <input type="number" step="0.01" class="form-control bg-dark text-white border-secondary" 
                                           id="preco_custo" name="preco_custo" value="<%=p.getPreco_custo()%>" required>
                                </div>

                                <div class="col-md-6">
                                    <label for="preco_venda" class="form-label text-secondary small">Preço de Venda (R$):</label>
                                    <input type="number" step="0.01" class="form-control bg-dark text-white border-secondary" 
                                           id="preco_venda" name="preco_venda" value="<%=p.getPreco_venda()%>" required>
                                </div>

                                <!-- Grupo de Botões -->
                                <div class="col-12 d-flex gap-3 mt-4">
                                    <button type="submit" class="btn btn-purple flex-grow-1 py-2">Alterar Produto</button>
                                    <button type="reset" class="btn btn-outline-secondary flex-grow-1 py-2">Limpar</button>
                                </div>

                            </div>
                        </form>

                        <div class="text-center mt-4">
                            <a href="../../index.html" class="text-decoration-none text-secondary small">← Voltar ao Menu Principal</a>
                        </div>

                    </div>
                </div>

                <!-- Bootstrap 5 JS -->
                <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
                
            <%}else {%>
            
                <div class="card shadow-lg p-4 text-center" style="max-width: 400px; width: 100%; background-color: #1e293b; border-color: #475569;">
                    <h4 class="text-danger fw-bold mb-3">Produto não encontrado!</h4>
                    <p class="text-secondary small mb-4">O ID informado não existe no banco de dados.</p>
                    <a href="index.html" class="btn btn-purple">Tentar Novamente</a>
                </div>
                
            <%}
           

        
        
        %>
        
        
    </body>
</html>
