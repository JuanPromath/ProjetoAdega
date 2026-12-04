<%-- 
    Document   : cli_exc
    Created on : 3 de dez. de 2026
    Author     : angel
--%>
<%@page import="br.com.dao.ClienteDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br" data-bs-theme="dark">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Status da Exclusão</title>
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

            String idParam = request.getParameter("id");
            boolean status = false;
            long id = 0;

            if (idParam != null && !idParam.trim().isEmpty()) {
                try {
                    id = Long.parseLong(idParam.trim());
                    ClienteDAO cDao = new ClienteDAO();
                    status = cDao.excluir(id);
                } catch (Exception e) {
                    status = false;
                }
            }

            if (status) {
        %>
                <div class="card shadow-lg p-4 text-center" style="max-width: 420px; width: 100%; background-color: #192231; border-color: #232d3f;">
                    <h4 class="text-white fw-bold mb-3">Cliente excluído com sucesso!</h4>
                    <p class="text-secondary small mb-4">O registro ID #<%= id %> foi removido do banco de dados.</p>
                    <a href="cli_exc.html" class="btn btn-purple w-100 py-2">OK</a>
                </div>
        <%
            } else {
        %>
                <div class="card shadow-lg p-4 text-center" style="max-width: 420px; width: 100%; background-color: #192231; border-color: #232d3f;">
                    <h4 class="text-danger fw-bold mb-3">Erro ao excluir cliente!</h4>
                    <p class="text-secondary small mb-4">O ID informado não existe na base de dados ou nenhum ID foi fornecido.</p>
                    <a href="cli_exc.html" class="btn btn-outline-secondary w-100 py-2">Voltar</a>
                </div>
        <%
            }
        %>

        <!-- Bootstrap 5 JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
