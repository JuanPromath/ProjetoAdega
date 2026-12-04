<%-- 
    Document   : cli_cad
    Created on : 3 de dez. de 2026, 20:56:49
    Author     : angel
--%>

<%@page import="java.sql.Date"%>
<%@page import="br.com.dao.ClienteDao"%>
<%@page import="br.com.model.Cliente"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Web App DELL</title>
        
        <link href="https://fonts.googleapis.com/css2?family=Roboto" rel="stylesheet">
        <link href="${pageContext.request.contextPath}/geral.css" rel="stylesheet" type="text/css"/>         
    </head>
    <body>
        <div class="container">
            <h2>feedback (CRTL)</h2>
            <%
                request.setCharacterEncoding("UTF-8");

               
                    // Instância obj. / Entrada
                    Cliente c = new Cliente();
                    c.setNome_completo(request.getParameter("nome_completo"));
                    c.setCpf(request.getParameter("cpf"));
                    c.setData_nascimento(Date.valueOf(request.getParameter("data_nascimento")));
                    c.setTelefone(request.getParameter("telefone"));
                    c.setEmail(request.getParameter("email"));
                    c.setEndereco(request.getParameter("endereco"));
                    c.setBairro(request.getParameter("bairro"));
                    c.setCidade(request.getParameter("cidade"));
                    c.setData_cadastro(Date.valueOf(request.getParameter("data_cadastro")));
                    


                    // SALVAR - GRAVAR
                    ClienteDao cDao = new ClienteDao();

                    if (cDao.adicionarCliente(c) == true){
                        out.println("<br> <b>Cliente inserido com sucesso!!!</b> ");
                    }else{
                        out.println("<br> <b>Cliente NÃO cadastrado!</b> ");
                    }

                    // Saída / Processamento
                    out.println("<br> <b>Nome Completo...:</b> " + c.getNome_completo());
                    out.println("<br> <b>CPF.............:</b> " + c.getCpf());
                    out.println("<br> <b>Telefone........:</b> " + c.getTelefone());
                    out.println("<br> <b>E-mail..........:</b> " + c.getEmail());
                    out.println("<br> <b>Cidade..........:</b> " + c.getCidade());
            %>
        </div>
    </body>
</html>