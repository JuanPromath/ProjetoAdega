<%-- 
    Document   : forn cad
    Created on : 3 de dez. de 2026, 22:32:14
    Author     : luidg
--%>

<%@page import="br.com.dao.FornecedorDao"%>
<%@page import="java.sql.Date"%>
<%@page import="br.com.model.Fornecedor"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Hello World!</h1>
        <%
            Fornecedor f = new Fornecedor();
            f.setRazao_social(request.getParameter("razao_social"));
            f.setNome_fantasia(request.getParameter("nome_fantasia"));
            f.setCnpj(request.getParameter("cnpj"));
            f.setTelefone(request.getParameter("telefone"));
            f.setEmail(request.getParameter("email"));
            f.setEndereco(request.getParameter("endereco"));
            f.setCidade(request.getParameter("cidade"));
            f.setData_cadastro(Date.valueOf(request.getParameter("data_cadastro")));
            FornecedorDao fdao = new FornecedorDao();
            if(fdao.adicionarFornecedor(f) == true){
                out.println("Fornecedor inserido com sucesso!");
           
           
           
           
            }else{
                out.println("Fornecedor não inserido!");
            }
           
            out.println("<br> <b>Razão Social...:</b> " + f.getRazao_social());
            out.println("<br> <b>Nome.............:</b> " + f.getNome_fantasia());
            out.println("<br> <b>Cnpj........:</b> " + f.getCnpj());
            out.println("<br> <b>Telefone..........:</b> " + f.getTelefone());
            out.println("<br> <b>Email..........:</b> " + f.getEmail());
                    
                    
           
        
        
        
        %>
    </body>
</html>