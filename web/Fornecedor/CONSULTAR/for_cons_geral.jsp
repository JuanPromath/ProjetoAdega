<%-- 
    Document   : cli_cons_geral
    Created on : 3 de dez. de 2026
    Author     : Luidge Henrrique
--%>
<%@page import="java.util.ArrayList"%>
<%@page import="br.com.model.Fornecedor"%>
<%@page import="br.com.dao.FornecedorDao"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br" data-bs-theme="dark">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Listagem Geral de Fornecedores</title>
        <!-- Bootstrap 5 CSS via CDN -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="../../lista.css"/>
    </head>
    <body class="min-vh-100 p-3 p-md-4" style="background-color: #0b0f19;">

        <div class="container-fluid px-md-4">
            
            <div class="d-flex justify-content-between align-items-center flex-wrap gap-3 mb-4">
                <div>
                    <h2 class="title-underline text-start h3 fw-bold text-white m-0">Fornecedores Cadastrados</h2>
                </div>
                <a href="../../index.html" class="btn btn-outline-secondary">← Voltar ao Menu</a>
            </div>

            <%
                FornecedorDao fDao = new FornecedorDao();
                ArrayList<Fornecedor> lista = fDao.selecionarGeral();
                
                if (lista != null && !lista.isEmpty()) {
                    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
            %>
                    <div class="table-card shadow-lg mb-4">
                        <div class="table-responsive">
                            <table class="table table-dark table-borderless custom-table align-middle">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Razão Social</th>
                                        <th>Nome Fantasia</th>
                                        <th>CNPJ</th>
                                        <th>Telefone</th>
                                        <th>E-mail</th>
                                        <th>Endereço</th>
                                        <th>Bairro</th>
                                        <th>Cidade</th>
                                        <th>Data Cad.</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <%
                                        for (Fornecedor f : lista) {
                                            
                                            String dataCad = (f.getData_cadastro() != null) ? sdf.format(f.getData_cadastro()) : "-";
                                    %>
                                            <tr>
                                                <td><span class="badge-id">#<%= f.getId() %></span></td>
                                                <td class="fw-semibold text-white"><%= f.getRazao_social()%></td>
                                                <td><%= f.getNome_fantasia() %></td>
                                                <td><%= f.getCnpj() %></td>
                                                <td><%= f.getTelefone() %></td>
                                                <td><%= f.getEmail() %></td>
                                                <td><%= f.getEndereco() %></td>
                                                <td><%= f.getBairro() %></td>
                                                <td><%= f.getCidade() %></td>
                                                <td><%= dataCad %></td>
                                            </tr>
                                    <%
                                        }
                                    %>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    
                    <div class="text-end text-secondary small">
                        Total de registros: <b><%= lista.size() %></b>
                    </div>

            <% } else { %>
            
                <div class="card shadow-lg p-5 text-center mx-auto" style="max-width: 450px; background-color: #1e293b; border-color: #475569;">
                    <h4 class="text-warning fw-bold mb-3">Nenhum fornecedor cadastrado!</h4>
                    <p class="text-secondary small mb-4">Não existem registros salvos no banco de dados.</p>
                    <a href="../CADASTRO/" class="btn btn-purple">Cadastrar Primeiro Fornecedor</a>
                </div>
                
            <% } %>

        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>