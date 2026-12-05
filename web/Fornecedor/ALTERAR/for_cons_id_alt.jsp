<%-- 
    Document   : cli_cons_id_alt
    Created on : 3 de dez. de 2026
    Author     : angel
--%>
<%@page import="br.com.model.Fornecedor"%>
<%@page import="br.com.dao.FornecedorDao"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br" data-bs-theme="dark">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Editar Fornecedor</title>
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
            h2.title-underline::after {
                content: '';
                display: block;
                width: 60px;
                height: 3px;
                background-color: #c084fc;
                margin: 10px auto 0 auto;
                border-radius: 2px;
            }
        </style>
    </head>
    <body class="min-vh-100 d-flex justify-content-center align-items-center p-3" style="background-color: #0b0f19;">
        
        <% 
            long id = Long.parseLong(request.getParameter("fornecedor_id"));
            FornecedorDao fDao = new FornecedorDao();
            Fornecedor f = fDao.selecionarPorId(id);
            
            String dataCadFormatada = "";
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

            if (f != null && f.getData_cadastro() != null) {
                dataCadFormatada = sdf.format(f.getData_cadastro());
            }
            
            if (f != null) { 
        %>
                
                <div class="card shadow-lg p-3 p-md-4" style="max-width: 680px; width: 100%; background-color: #1e293b; border-color: #475569;">
                    <div class="card-body">

                        <h2 class="title-underline text-center h4 fw-bold text-white mb-4">Editar Cliente</h2>

                        <form action="for_alt.jsp" method="post">
                            <!-- 1. Campo ID (id_cliente) -->
                            <input type="hidden" name="id" value="<%= f.getId() %>">
                            <!-- 10. Campo Data Cadastro (preservado) -->
                            <input type="hidden" name="data_cadastro2" value="<%= dataCadFormatada %>">

                            <div class="row g-3">
                                
                                <!-- Razão Social e Nome Fantasia -->
                                <div class="col-md-6">
                                    <label for="razao_social" class="form-label text-secondary small">Razão Social:</label>
                                    <input type="text" class="form-control bg-dark text-white border-secondary" value = "<%=f.getRazao_social()%>" id="razao_social" name="razao_social" maxlength="100" required>
                                </div>

                                <div class="col-md-6">
                                    <label for="nome_fantasia" class="form-label text-secondary small">Nome Fantasia:</label>
                                    <input type="text" class="form-control bg-dark text-white border-secondary" value = "<%=f.getNome_fantasia()%>" id="nome_fantasia" name="nome_fantasia" maxlength="100" required>
                                </div>
                                
                                <!-- CNPJ e Telefone -->
                                <div class="col-md-6">
                                    <label for="cnpj" class="form-label text-secondary small">CNPJ:</label>
                                    <input type="text" class="form-control bg-dark text-white border-secondary" value = "<%=f.getCnpj()%>" id="cnpj" name="cnpj" maxlength="18" placeholder="00.000.000/0000-00" required>
                                </div>

                                <div class="col-md-6">
                                    <label for="telefone" class="form-label text-secondary small">Telefone:</label>
                                    <input type="text" class="form-control bg-dark text-white border-secondary" value = "<%=f.getTelefone()%>" id="telefone" name="telefone" maxlength="15" required>
                                </div>

                                <!-- E-mail Comercial -->
                                <div class="col-12">
                                    <label for="email" class="form-label text-secondary small">E-mail Comercial:</label>
                                    <input type="email" class="form-control bg-dark text-white border-secondary" value = "<%=f.getEmail()%>" id="email" name="email" maxlength="100" required>
                                </div>

                                <!-- Endereço -->
                                <div class="col-12">
                                    <label for="endereco" class="form-label text-secondary small">Endereço:</label>
                                    <input type="text" class="form-control bg-dark text-white border-secondary" id="endereco" value = "<%=f.getEndereco()%>" name="endereco" maxlength="150" required>
                                </div>

                                <!-- Bairro e Cidade -->
                                <div class="col-md-6">
                                    <label for="bairro" class="form-label text-secondary small">Bairro:</label>
                                    <input type="text" class="form-control bg-dark text-white border-secondary" value = "<%=f.getBairro()%>" id="bairro" name="bairro" maxlength="50" required>
                                </div>

                                <div class="col-md-6">
                                    <label for="cidade" class="form-label text-secondary small">Cidade:</label>
                                    <input type="text" class="form-control bg-dark text-white border-secondary" value = "<%=f.getCidade()%>" id="cidade" name="cidade" maxlength="50" required>
                                </div>

                                <!-- Data de Cadastro -->
                                <div class="col-md-6">
                                    <label for="data_cadastro" class="form-label text-secondary small">Data de Cadastro:</label>
                                    <input type="date" class="form-control bg-dark text-white border-secondary" id="data_cadastro" value = "<%=f.getData_cadastro()%>" name="data_cadastro" required>
                                </div>

                                <!-- Botões -->
                                <div class="col-12 d-flex gap-3 mt-4">
                                    <button type="submit" class="btn btn-purple flex-grow-1 py-2">Alterar Fornecedor</button>
                                    <button type="reset" class="btn btn-outline-secondary flex-grow-1 py-2">Limpar</button>
                                </div>

                            </div>
                        </form>

                        <div class="text-center mt-4">
                            <a href="../../index.html" class="text-decoration-none text-secondary small">← Voltar ao Menu Principal</a>
                        </div>

                    </div>
                </div>
                
            <% } else { %>
            
                <div class="card shadow-lg p-4 text-center" style="max-width: 400px; width: 100%; background-color: #1e293b; border-color: #475569;">
                    <h4 class="text-danger fw-bold mb-3">Fornecedor não encontrado!</h4>
                    <p class="text-secondary small mb-4">O ID informado não existe no banco de dados.</p>
                    <a href="index.html" class="btn btn-purple">Tentar Novamente</a>
                </div>
                
            <% } %>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>