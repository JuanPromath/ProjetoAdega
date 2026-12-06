<%-- 
    Document   : prod_cad
    Created on : 29 de nov. de 2026, 10:22:19
    Author     : Juan Pablo
--%>

<%@page import="br.com.dao.ProdutoDao"%>
<%@page import="br.com.model.Produto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Status do Cadastro</title>
        
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="../../feedback.css" rel="stylesheet" type="text/css"/>         
        
    </head>
    <body class="min-vh-100 d-flex justify-content-center align-items-center p-3" style="background-color: #0b0f19;">
        <div class="card shadow-lg p-3 p-md-4" style="max-width: 520px; width: 100%; background-color: #1e293b; border-color: #475569;">
            <div class="card-body">
                <%
                    request.setCharacterEncoding("UTF-8"); //Encoding "UTF-8"

                    // Instância obj. / Entrada
                    Produto p = new Produto();
                    p.setId_fornecedor(Long.parseLong(request.getParameter("id_fornecedor")));
                    p.setCodigo_barras(request.getParameter("codigo_barras"));
                    p.setNome(request.getParameter("nome_produto"));
                    p.setCategoria(request.getParameter("categoria"));
                    p.setQuantidade(Integer.parseInt(request.getParameter("quantidade_estoque")));
                    p.setEstoque_minimo(Integer.parseInt(request.getParameter("estoque_minimo")));
                    p.setPreco_custo(Double.parseDouble(request.getParameter("preco_custo")));
                    p.setPreco_venda(Double.parseDouble(request.getParameter("preco_venda")));

                    String status;
                    if(request.getParameter("status_ativo").equals("1")){
                        status = "Ativo";
                    }else{
                        status = "Inativo";
                    }
                    p.setStatus(status);

                    //SALVAR - GRAVAR
                    ProdutoDao pDao = new ProdutoDao();

                    if (pDao.adicionarProduto(p) == true){
                        out.println("<h4 class='text-white text-center fw-bold mb-3'>Produto inserido com sucesso!!!</h4>");
                    }else{
                        out.println("<h4 class='text-danger text-center fw-bold mb-3'>Produto NÃO cadastrado!</h4>");
                    }          
                %>
                <div class="bg-dark p-3 rounded text-white small mb-4 border border-secondary">
                    <p class="mb-1"><b>Nome...:</b> <%= p.getNome() %></p>
                    <p class="mb-1"><b>Código de Barras:</b> <%= p.getCodigo_barras() %></p>
                    <p class="mb-1"><b>Categoria.......:</b> <%= p.getCategoria() %></p>
                    <p class="mb-1"><b>Quantidade......:</b> <%= p.getQuantidade() %></p>
                    <p class="mb-1"><b>Estoque Mínimo..:</b> <%= p.getEstoque_minimo() %></p>
                    <p class="mb-1"><b>Preco Custo.....:</b> <%= p.getPreco_custo() %></p>
                    <p class="mb-1"><b>Preco Venda.....:</b> <%= p.getPreco_venda() %></p>
                    <p class="mb-0"><b>Status..........:</b> <%= p.getStatus() %></p>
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

        
    </body>
</html>
