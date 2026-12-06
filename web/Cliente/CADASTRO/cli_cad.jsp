<%-- 
    Document   : cli_cad
    Created on : 3 de dez. de 2026
    Author     : Nicolas Farias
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
        <title>Status do Cadastro</title>
        <!-- Bootstrap 5 CSS via CDN -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="../../feedback.css" rel="stylesheet">
    </head>
    <body class="min-vh-100 d-flex justify-content-center align-items-center p-3" style="background-color: #0b0f19;">
        
        <div class="card shadow-lg p-3 p-md-4" style="max-width: 520px; width: 100%; background-color: #1e293b; border-color: #475569;">
            <div class="card-body">
                
                <%
                    request.setCharacterEncoding("UTF-8"); // Encoding "UTF-8"

                    // Entrada e Conversão da Data de Nascimento
                    String dataNascStr = request.getParameter("data_nascimento");
                    Date dataNasc = null;
                    if (dataNascStr != null && !dataNascStr.trim().isEmpty()) {// verifica se o parametro não é nulo e se não esta vazio
                        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");//instancia um formatador no padrão de datas do Bd
                        dataNasc = sdf.parse(dataNascStr);//utiliza o formatador para transforma a string do parametro em tipo Date
                    }

                    // Instância do objeto Cliente (Entrada de Dados)
                    Cliente cli = new Cliente();// popula a instância cliente com os parametros passados na requisição
                    cli.setNome_completo(request.getParameter("nome_completo"));
                    cli.setCpf(request.getParameter("cpf"));
                    cli.setData_nascimento(dataNasc);
                    cli.setTelefone(request.getParameter("telefone"));
                    cli.setEmail(request.getParameter("email"));
                    cli.setEndereco(request.getParameter("endereco"));
                    cli.setBairro(request.getParameter("bairro"));
                    cli.setCidade(request.getParameter("cidade"));
                    cli.setData_cadastro(new Date());

                    // SALVAR - GRAVAR
                    ClienteDAO cliDAO = new ClienteDAO();

                    if (cliDAO.cadastrar(cli) == true) {//chama o método que cadastra o cliente no BD, e informa com a validação se a operação foi bem sucedida ou não
                        out.println("<h4 class='text-white text-center fw-bold mb-3'>Cliente inserido com sucesso!!!</h4>");
                    } else {
                        out.println("<h4 class='text-danger text-center fw-bold mb-3'>Cliente NÃO cadastrado!</h4>");
                    }

                    // Saída / Processamento
                    SimpleDateFormat sdfExibicao = new SimpleDateFormat("dd/MM/yyyy");// instancia um formatador no padrão de datas tradicional
                    String dataNascFormatada = (cli.getData_nascimento() != null) ? sdfExibicao.format(cli.getData_nascimento()) : "";// transforma a data de nascimento se ela existir em string
                %>
                <!-- exibição dos dados passados -->
                <div class="bg-dark p-3 rounded text-white small mb-4 border border-secondary">
                    <p class="mb-1"><b>Nome Completo...:</b> <%= cli.getNome_completo() %></p>
                    <p class="mb-1"><b>CPF.............:</b> <%= cli.getCpf() %></p>
                    <p class="mb-1"><b>Data Nascimento.:</b> <%= dataNascFormatada %></p>
                    <p class="mb-1"><b>Telefone........:</b> <%= cli.getTelefone() %></p>
                    <p class="mb-1"><b>E-mail..........:</b> <%= cli.getEmail() %></p>
                    <p class="mb-1"><b>Endereço........:</b> <%= cli.getEndereco() %></p>
                    <p class="mb-1"><b>Bairro..........:</b> <%= cli.getBairro() %></p>
                    <p class="mb-0"><b>Cidade..........:</b> <%= cli.getCidade() %></p>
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