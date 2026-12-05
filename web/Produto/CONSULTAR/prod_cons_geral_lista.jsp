<%-- 
    Document   : prod_cons_geral_lista
    Created on : 1 de dez. de 2026, 16:51:22
    Author     : Juan Pablo
--%>

<%@page import="br.com.dao.ProdutoDao"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="br.com.model.Produto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Listagem Geral de Produtos</title>
        <!-- Bootstrap 5 CSS via CDN -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="../../lista.css"/>
    </head>
    <body class="min-vh-100 p-3 p-md-4" style="background-color: #0b0f19;">
        
        <div class="container-fluid px-md-4">
            <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">
                <div>
                    <h2 class="title-underline text-start h3 fw-bold text-white m-0">Produtos Cadastrados</h2>
                </div>
                <a href="../../index.html" class="btn btn-outline-secondary">← Voltar ao Menu</a>
            </div>
        <% 
            
            List<Produto> lista =  new ArrayList<Produto>();
            

            ProdutoDao pDao = new ProdutoDao();
            
            lista = pDao.selecionarGeral();
            

            if(lista != null && !lista.isEmpty()){ %>
                
                <div class="table-card shadow-lg mb-4">
                    <div class="table-responsive">
                        <table class="table table-dark table-borderless custom-table align-middle">

                            <thead>
                                <tr>
                                    <th>Id</th>
                                    <th>Id Fornecedor</th>
                                    <th>nome</th>
                                    <th>categoria</th>
                                    <th>quantidade</th>
                                    <th>estoque mínimo</th>
                                    <th>preco de custo</th>
                                    <th>preco de venda</th>
                                    <th>codigo de barras</th>
                                    <th>status</th>
                                </tr>
                            </thead>

                            <tbody>
                                <%
                                    for(Produto p : lista){
                                %>
                                    <tr>
                                        <td><span class="badge-id">#<%= p.getId()%></span></td>
                                        <td class="fw-semibold text-white"><%= p.getId_fornecedor()%></td>
                                        <td><%= p.getNome()%></td>
                                        <td><%= p.getCategoria()%></td>
                                        <td><%= p.getQuantidade()%></td>
                                        <td><%= p.getEstoque_minimo()%></td>
                                        <td><%= p.getPreco_custo()%></td>
                                        <td><%= p.getPreco_venda()%></td>
                                        <td><%= p.getCodigo_barras()%></td>
                                        <td><%= p.getStatus()%></td>
                                    </tr>
                                <%  } %>
                            </tbody>

                        </table>
                    </div>
                </div>
                <div class="text-end text-secondary small">
                    Total de registros: <b><%= lista.size() %></b>
                </div>
            
            <% } else { %>
                <div class="card shadow-lg p-5 text-center mx-auto" style="max-width: 450px; background-color: #1e293b; border-color: #475569;">
                    <h4 class="text-warning fw-bold mb-3">Nenhum produto cadastrado!</h4>
                    <p class="text-secondary small mb-4">Não existem registros salvos no banco de dados.</p>
                    <a href="../CADASTRO/" class="btn btn-purple">Cadastrar Primeiro Produto</a>
                </div>
            <% } %>
        
        </div>    
        
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
