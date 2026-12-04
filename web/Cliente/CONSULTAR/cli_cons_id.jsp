<%-- 
    Document   : cli_cons_id
    Created on : 3 de dez. de 2026
    Author     : angel
--%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="br.com.model.Cliente"%>
<%@page import="br.com.dao.ClienteDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br" data-bs-theme="dark">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Detalhes do Cliente</title>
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
            String idParam = request.getParameter("id");
            Cliente c = null;

            if (idParam != null && !idParam.trim().isEmpty()) {
                try {
                    long id = Long.parseLong(idParam.trim());
                    ClienteDAO cDao = new ClienteDAO();
                    c = cDao.consultarId(id);
                } catch (Exception e) {
                    c = null;
                }
            }
            
            if (c != null && c.getId() > 0) { 
                SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");
                String dataNascStr = (c.getData_nascimento() != null) ? sdf.format(c.getData_nascimento()) : "N/A";
                String dataCadStr = (c.getData_cadastro() != null) ? sdf.format(c.getData_cadastro()) : "N/A";
        %>
                
                <div class="card shadow-lg p-3 p-md-4" style="max-width: 580px; width: 100%; background-color: #1e293b; border-color: #475569;">
                    <div class="card-body">

                        <h2 class="title-underline text-center h4 fw-bold text-white mb-4">Dados do Cliente</h2>

                        <div class="bg-dark p-3 rounded border border-secondary text-white mb-4">
                            <p class="mb-2"><b>ID...............:</b> <%= c.getId() %></p>
                            <p class="mb-2"><b>Nome Completo....:</b> <%= c.getNome_completo() %></p>
                            <p class="mb-2"><b>CPF..............:</b> <%= c.getCpf() %></p>
                            <p class="mb-2"><b>Data Nascimento..:</b> <%= dataNascStr %></p>
                            <p class="mb-2"><b>Telefone.........:</b> <%= c.getTelefone() %></p>
                            <p class="mb-2"><b>E-mail...........:</b> <%= c.getEmail() %></p>
                            <p class="mb-2"><b>Endereço.........:</b> <%= c.getEndereco() %></p>
                            <p class="mb-2"><b>Bairro...........:</b> <%= c.getBairro() %></p>
                            <p class="mb-2"><b>Cidade...........:</b> <%= c.getCidade() %></p>
                            <p class="mb-0"><b>Data Cadastro....:</b> <%= dataCadStr %></p>
                        </div>

                        <div class="d-flex gap-2">
                            <a href="cli_cons_id.html" class="btn btn-purple flex-grow-1 py-2">Nova Consulta</a>
                            <a href="../../index.html" class="btn btn-outline-secondary flex-grow-1 py-2">Menu Principal</a>
                        </div>

                    </div>
                </div>

            <% } else { %>
            
                <div class="card shadow-lg p-4 text-center" style="max-width: 400px; width: 100%; background-color: #1e293b; border-color: #475569;">
                    <h4 class="text-danger fw-bold mb-3">Cliente não encontrado!</h4>
                    <p class="text-secondary small mb-4">O ID informado não existe na base de dados.</p>
                    <a href="cli_cons_id.html" class="btn btn-purple">Tentar Novamente</a>
                </div>
                
            <% } %>

    </body>
</html>