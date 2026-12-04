<%-- 
    Document   : cli_cons_id_alt
    Created on : 3 de dez. de 2026
    Author     : angel
--%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="br.com.dao.ClienteDAO"%>
<%@page import="br.com.model.Cliente"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br" data-bs-theme="dark">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Editar Cliente</title>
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
            long id = Long.parseLong(request.getParameter("id"));
            ClienteDAO cDao = new ClienteDAO();
            Cliente c = cDao.consultarId(id);
            
            String dataNascFormatada = "";
            String dataCadFormatada = "";
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

            if (c != null && c.getData_nascimento() != null) {
                dataNascFormatada = sdf.format(c.getData_nascimento());
            }
            if (c != null && c.getData_cadastro() != null) {
                dataCadFormatada = sdf.format(c.getData_cadastro());
            }
            
            if (c != null && c.getId() > 0) { 
        %>
                
                <div class="card shadow-lg p-3 p-md-4" style="max-width: 680px; width: 100%; background-color: #1e293b; border-color: #475569;">
                    <div class="card-body">

                        <h2 class="title-underline text-center h4 fw-bold text-white mb-4">Editar Cliente</h2>

                        <form action="cli_alt.jsp" method="post">
                            <!-- 1. Campo ID (id_cliente) -->
                            <input type="hidden" name="id" value="<%= c.getId() %>">
                            <!-- 10. Campo Data Cadastro (preservado) -->
                            <input type="hidden" name="data_cadastro" value="<%= dataCadFormatada %>">

                            <div class="row g-3">

                                <!-- 2. Nome Completo -->
                                <div class="col-12">
                                    <label for="nome_completo" class="form-label text-secondary small">Nome Completo:</label>
                                    <input type="text" class="form-control bg-dark text-white border-secondary" id="nome_completo" name="nome_completo" maxlength="100" value="<%= c.getNome_completo() %>" required>
                                </div>

                                <!-- 3. CPF & 4. Data de Nascimento -->
                                <div class="col-md-6">
                                    <label for="cpf" class="form-label text-secondary small">CPF:</label>
                                    <input type="text" class="form-control bg-dark text-white border-secondary" id="cpf" name="cpf" maxlength="14" value="<%= c.getCpf() %>" required>
                                </div>

                                <div class="col-md-6">
                                    <label for="data_nascimento" class="form-label text-secondary small">Data de Nascimento:</label>
                                    <input type="date" class="form-control bg-dark text-white border-secondary" id="data_nascimento" name="data_nascimento" value="<%= dataNascFormatada %>" required>
                                </div>

                                <!-- 5. Telefone & 6. E-mail -->
                                <div class="col-md-6">
                                    <label for="telefone" class="form-label text-secondary small">Telefone:</label>
                                    <input type="text" class="form-control bg-dark text-white border-secondary" id="telefone" name="telefone" value="<%= c.getTelefone() %>" required>
                                </div>

                                <div class="col-md-6">
                                    <label for="email" class="form-label text-secondary small">E-mail:</label>
                                    <input type="email" class="form-control bg-dark text-white border-secondary" id="email" name="email" value="<%= c.getEmail() %>" required>
                                </div>

                                <!-- 7. Endereço -->
                                <div class="col-12">
                                    <label for="endereco" class="form-label text-secondary small">Endereço:</label>
                                    <input type="text" class="form-control bg-dark text-white border-secondary" id="endereco" name="endereco" value="<%= c.getEndereco() %>" required>
                                </div>

                                <!-- 8. Bairro & 9. Cidade -->
                                <div class="col-md-6">
                                    <label for="bairro" class="form-label text-secondary small">Bairro:</label>
                                    <input type="text" class="form-control bg-dark text-white border-secondary" id="bairro" name="bairro" value="<%= c.getBairro() %>" required>
                                </div>

                                <div class="col-md-6">
                                    <label for="cidade" class="form-label text-secondary small">Cidade:</label>
                                    <input type="text" class="form-control bg-dark text-white border-secondary" id="cidade" name="cidade" value="<%= c.getCidade() %>" required>
                                </div>

                                <!-- Botões -->
                                <div class="col-12 d-flex gap-3 mt-4">
                                    <button type="submit" class="btn btn-purple flex-grow-1 py-2">Alterar Cliente</button>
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
                    <h4 class="text-danger fw-bold mb-3">Cliente não encontrado!</h4>
                    <p class="text-secondary small mb-4">O ID informado não existe no banco de dados.</p>
                    <a href="cli_ed.jsp" class="btn btn-purple">Tentar Novamente</a>
                </div>
                
            <% } %>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>