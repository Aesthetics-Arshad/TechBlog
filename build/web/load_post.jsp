<%@page import="com.tech.blog.entities.User"%>
<%@page import="com.tech.blog.dao.LikeDao"%>
<%@page import="com.tech.blog.entities.Post"%>
<%@page import="java.util.List"%>
<%@page import="com.tech.blog.dao.PostDao"%>
<%@page import="com.tech.blog.helper.ConnectionProvider"%>
<div class="row">
    
    <%
        
        User uu=(User)session.getAttribute("currentUser");

        PostDao d = new PostDao(ConnectionProvider.getConnection());
        int cid = Integer.parseInt(request.getParameter("cid"));
        List<Post> posts = null;
        if (cid == 0) {
            posts = d.getAllPost();
        } else {
            posts = d.getPostByCatId(cid);
        }
        if (posts.size() == 0) {
            out.println("<h3 class='display-3 text-center'>No Posts in this category</h3>");
            return;
        }

        for (Post p : posts) {
    %>
    <div class="col-md-6 col-lg-4 mt-2 ">
        <div class="card shadow-sm" style="width: 100%; min-height: 350px;">
            <img src="blog_pics/<%= p.getpPic()%>" 
                 class="card-img-top img-fluid"
                 style="max-height: 300px; object-fit: cover; background: #fff; padding: 2px;">

            <div class="card-body">
                <h6 class="card-title fw-bold"><%= p.getpTitle()%></h6>
                <p class="card-text text-muted" style="font-size: 0.9rem;">
                    <%= p.getpContent()%>
                </p>
                <% if (p.getpCode() != null && !p.getpCode().isEmpty()) {%>
                <pre style="background-color: #f8f9fa; font-size: 0.85rem; padding: 8px; border-radius: 5px; white-space: pre-wrap;">
                    <%= p.getpCode()%>
                </pre>
                <% } %>
            </div>


            <div  class="card-footer bg-dark text-center">
                <%
                LikeDao ld=new LikeDao(ConnectionProvider.getConnection());
                %>
                <a href="#!"  onclick="doLike(<%=p.getPid()%>,<%=uu.getId()%>)"  class="btn  btn-outline-light btn-sm "><i class="fa fa-thumbs-o-up"></i><span class="like-counter"><%= ld.countLikeOnPost(p.getPid())%> </span></a>
                <a href="show_blog_page.jsp?post_id=<%= p.getPid()%>" class="btn  btn-outline-light btn-sm ">Read More..</a>

                <a href="#!" class="btn  btn-outline-light btn-sm "><i class="fa fa-commenting-o"></i><span> 100</span></a>

            </div>
        </div>

    </div>
    <%
        }
    %>


</div>
