<%-- 
    Document   : prod_cons_id_alt
    Created on : 28 de nov. de 2026, 23:06:12
    Author     : angel
--%>

<%@page import="br.com.model.Produto"%>
<%@page import="br.com.dao.ProdutoDao"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        
        <% 
        
            long id = Long.parseLong(request.getParameter("id_produto"));
            
            ProdutoDao pDao = new ProdutoDao();
            
            Produto p = new Produto();
            
            p = pDao.selecionarPorId(id);
            
            request.setAttribute("p", p);
            
            if(p != null){%>
                <!-- mostrar informações do produto aqui!!!!!-->
                
                <form action="prod_alt.jsp" method="post">
                    <p>
                        <input type="number" name="id_produto" hidden value="${p.id}">

                    </p>

                    <p>
                        <label for="id_fornecedor">ID do Fornecedor (FK):</label><br>
                        <input type="number" id="id_fornecedor" name="id_fornecedor" value="${p.id_fornecedor}" required>
                    </p>
                    <p>
                        <label for="codigo_barras">Código de Barras (EAN):</label><br>
                        <input type="text" id="codigo_barras" name="codigo_barras" maxlength="30" value="${p.codigo_barras}" required>
                    </p>
                    <p>
                        <label for="nome_produto">Nome do Produto:</label><br>
                        <input type="text" id="nome_produto" name="nome_produto" maxlength="100" value="${p.nome}"required>
                    </p>
                    <p>
                        <label for="categoria">Categoria:</label><br>
                        <select id="categoria" name="categoria" required>
                            <option value="">Selecione...</option>
                            <option value="Vinhos" ${p.categoria == "Vinhos" ? 'selected' : ''}>Vinhos</option>
                            <option value="Cervejas" <% if(p.getCategoria().equals("Cervejas")){%> selected<%}%>>Cervejas</option>
                            <option value="Destilados" <% if(p.getCategoria().equals("Destilados")){%> selected<%}%>>Destilados</option>
                            <option value="Gelo" <% if(p.getCategoria().equals("Gelo")){%> selected<%}%>>Gelo</option>
                            <option value="Sem Álcool" <% if(p.getCategoria().equals("Sem Álcool")){%> selected<%}%>>Sem Álcool</option>
                        </select>
                    </p>
                    <p>
                        <label for="quantidade_estoque">Quantidade em Estoque:</label><br>
                        <input type="number" id="quantidade_estoque" value="<%=p.getQuantidade()%>" name="quantidade_estoque" min="0" required>
                    </p>
                    <p>
                        <label for="estoque_minimo">Estoque Mínimo:</label><br>
                        <input type="number" id="estoque_minimo" value="<%=p.getEstoque_minimo()%>" name="estoque_minimo" min="0" required>
                    </p>
                    <p>
                        <label for="preco_custo">Preço de Custo (R$):</label><br>
                        <input type="number" step="0.01" id="preco_custo" value="<%=p.getPreco_custo()%>" name="preco_custo" required>
                    </p>
                    <p>
                        <label for="preco_venda">Preço de Venda (R$):</label><br>
                        <input type="number" step="0.01" id="preco_venda" value="<%=p.getPreco_venda()%>" name="preco_venda" required>
                    </p>
                    <p>
                        <label for="status_ativo">Status:</label><br>
                        <select id="status_ativo" name="status_ativo" required>
                            <option value="1" <% if(p.getStatus().equals("Ativo")){%> selected<%}%>>1 - Ativo</option>
                            <option value="0" <% if(p.getStatus().equals("Inativo")){%> selected<%}%>>0 - Inativo</option>
                        </select>
                    </p>
            
                    <button type="submit">Cadastrar Produto</button>
                    <button type="reset">Limpar</button>
                </form>
                
            <%}else {%>
            
                <p>produto não encontrado!</p>
                
            <%}
           

        
        
        %>
        
        
    </body>
</html>
