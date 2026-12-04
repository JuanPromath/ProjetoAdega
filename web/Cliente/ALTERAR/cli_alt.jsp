<%-- 
    Document   : cli_alt
    Created on : 3 de dez. de 2026
    Author     : angel
--%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>
<%@page import="br.com.model.Cliente"%>
<%@page import="br.com.dao.ClienteDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-br" data-bs-theme="dark">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Alterar Cliente</title>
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

            long id = Long.parseLong(request.getParameter("id"));
            String nome = request.getParameter("nome_completo");
            String cpf = request.getParameter("cpf");
            String dataNascStr = request.getParameter("data_nascimento");
            String telefone = request.getParameter("telefone");
            String email = request.getParameter("email");
            String endereco = request.getParameter("endereco");
            String bairro = request.getParameter("bairro");
            String cidade = request.getParameter("cidade");
            String dataCadStr = request.getParameter("data_cadastro");

            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

            Cliente c = new Cliente();
            c.setId(id);
            c.setNome_completo(nome);
            c.setCpf(cpf);
            
            if (dataNascStr != null && !dataNascStr.trim().isEmpty()) {
                c.setData_nascimento(sdf.parse(dataNascStr));
            }
            
            c.setTelefone(telefone);
            c.setEmail(email);
            c.setEndereco(endereco);
            c.setBairro(bairro);
            c.setCidade(cidade);

            if (dataCadStr != null && !dataCadStr.trim().isEmpty()) {
                c.setData_cadastro(sdf.parse(dataCadStr));
            } else {
                c.setData_cadastro(new Date());
            }

            ClienteDAO cDao = new ClienteDAO();
            boolean status = cDao.alterar(c);

            if (status) {
        %>
                <div class="card shadow-lg p-4 text-center" style="max-width: 420px; width: 100%; background-color: #192231; border-color: #232d3f;">
                    <h4 class="text-white fw-bold mb-3">Cliente alterado com sucesso!</h4>
                    <p class="text-secondary small mb-4">As informações foram atualizadas na base de dados.</p>
                    <a href="cli_cons_id_alt.jsp" class="btn btn-purple w-100 py-2">OK</a>
                </div>
        <%
            } else {
        %>
                <div class="card shadow-lg p-4 text-center" style="max-width: 420px; width: 100%; background-color: #192231; border-color: #232d3f;">
                    <h4 class="text-danger fw-bold mb-3">Erro ao alterar cliente!</h4>
                    <p class="text-secondary small mb-4">Não foi possível atualizar o registro.</p>
                    <a href="cli_cons_id_alt.jsp" class="btn btn-outline-secondary w-100 py-2">Voltar</a>
                </div>
        <%
            }
        %>
    </body>
</html>