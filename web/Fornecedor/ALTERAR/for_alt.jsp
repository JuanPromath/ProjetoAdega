<%-- 
    Document   : cli_alt
    Created on : 3 de dez. de 2026
    Author     : angel
--%>
<%@page import="br.com.dao.FornecedorDao"%>
<%@page import="br.com.model.Fornecedor"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>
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
            
            Fornecedor f = new Fornecedor();
            f.setId(Long.parseLong(request.getParameter("id")));
            f.setRazao_social(request.getParameter("razao_social"));
            f.setNome_fantasia(request.getParameter("nome_fantasia"));
            f.setCnpj(request.getParameter("cnpj"));
            f.setTelefone(request.getParameter("telefone"));
            f.setEmail(request.getParameter("email"));
            f.setEndereco(request.getParameter("endereco"));
            f.setCidade(request.getParameter("cidade"));
            f.setBairro(request.getParameter("bairro"));
            
            
            String dataCadStr = request.getParameter("data_cadastro");

            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            
            f.setData_cadastro(sdf.parse(request.getParameter("data_cadastro")));
            out.println(dataCadStr);
  

            FornecedorDao fDao = new FornecedorDao();
            boolean status = fDao.atualizarFornecedor(f);

            if (status) {
        %>
                <div class="card shadow-lg p-4 text-center" style="max-width: 420px; width: 100%; background-color: #192231; border-color: #232d3f;">
                    <h4 class="text-white fw-bold mb-3">Fornecedor alterado com sucesso!</h4>
                    <p class="text-secondary small mb-4">As informações foram atualizadas na base de dados.</p>
                    <a href="index.html" class="btn btn-purple w-100 py-2">OK</a>
                </div>
        <%
            } else {
        %>
                <div class="card shadow-lg p-4 text-center" style="max-width: 420px; width: 100%; background-color: #192231; border-color: #232d3f;">
                    <h4 class="text-danger fw-bold mb-3">Erro ao alterar fornecedor!</h4>
                    <p class="text-secondary small mb-4">Não foi possível atualizar o registro.</p>
                    <a href="index.html" class="btn btn-outline-secondary w-100 py-2">Voltar</a>
                </div>
        <%
            }
        %>
    </body>
</html>