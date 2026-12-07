<%-- 
    Document   : forn cad
    Created on : 3 de dez. de 2026, 22:32:14
    Author     : Luidge Henrrique
--%>

<%@page import="java.text.SimpleDateFormat"%>
<%@page import="br.com.dao.FornecedorDao"%>
<%@page import="java.sql.Date"%>
<%@page import="br.com.model.Fornecedor"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Status do Cadastro</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="../../feedback.css" rel="stylesheet">
    </head>
    <body class="min-vh-100 d-flex justify-content-center align-items-center p-3" style="background-color: #0b0f19;">

        <div class="card shadow-lg p-3 p-md-4" style="max-width: 520px; width: 100%; background-color: #1e293b; border-color: #475569;">
            <div class="card-body">
                
                <%
                    request.setCharacterEncoding("UTF-8"); // Encoding "UTF-8"
                    
                    // Instância da classe Fornecedor (Entrada de Dados)
                    Fornecedor f = new Fornecedor();// popula a instância f com os parametros passados na requisição
                    f.setRazao_social(request.getParameter("razao_social"));
                    f.setNome_fantasia(request.getParameter("nome_fantasia"));
                    f.setCnpj(request.getParameter("cnpj"));
                    f.setTelefone(request.getParameter("telefone"));
                    f.setEmail(request.getParameter("email"));
                    f.setEndereco(request.getParameter("endereco"));
                    f.setCidade(request.getParameter("cidade"));
                    f.setData_cadastro(Date.valueOf(request.getParameter("data_cadastro")));
                    f.setBairro(request.getParameter("bairro"));
                    FornecedorDao fdao = new FornecedorDao();//classe que interage com BD
                    
                    if(fdao.adicionarFornecedor(f) == true){//chama o método que cadastra o fornecedor no BD, e informa com a validação se a operação foi bem sucedida ou não
                        out.println("<h4 class='text-white text-center fw-bold mb-3'>Fornecedor inserido com sucesso!!!</h4>");
                    }else{
                        out.println("<h4 class='text-danger text-center fw-bold mb-3'>Fornecedor NÃO cadastrado!</h4>");
                    }

                    // Saída / Processamento
                    SimpleDateFormat sdfExibicao = new SimpleDateFormat("dd/MM/yyyy");// instancia um formatador no padrão de datas tradicional
                    String dataCadastroFormatada = (f.getData_cadastro() != null) ? sdfExibicao.format(f.getData_cadastro()) : "";// transforma a data de cadastro se ela existir em string
                %>
                <!-- exibição dos dados passados -->
                <div class="bg-dark p-3 rounded text-white small mb-4 border border-secondary">
                    <p class="mb-1"><b>Razão Social...:</b> <%= f.getRazao_social() %></p>
                    <p class="mb-1"><b>Nome Fantasia...:</b> <%= f.getNome_fantasia() %></p>
                    <p class="mb-1"><b>CNPJ.............:</b> <%= f.getCnpj() %></p>
                    <p class="mb-1"><b>Data Cadastro.:</b> <%= dataCadastroFormatada %></p>
                    <p class="mb-1"><b>Telefone........:</b> <%= f.getTelefone() %></p>
                    <p class="mb-1"><b>E-mail..........:</b> <%= f.getEmail() %></p>
                    <p class="mb-1"><b>Endereço........:</b> <%= f.getEndereco() %></p>
                    <p class="mb-1"><b>Bairro..........:</b> <%= f.getBairro() %></p>
                    <p class="mb-0"><b>Cidade..........:</b> <%= f.getCidade() %></p>
                </div>

                <div class="d-flex gap-2">
                    <a href="index.html" class="btn btn-purple flex-grow-1 py-2">Novo Cadastro</a>
                    <a href="../../index.html" class="btn btn-outline-secondary flex-grow-1 py-2">Menu Principal</a>
                </div>

            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
        
        
    </body>
</html>