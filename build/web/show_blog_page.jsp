<%@page import="com.tech.blog.dao.LikeDao"%>
<%@page import="java.text.DateFormat"%>
<%@page import="com.tech.blog.dao.userdao"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.tech.blog.entities.category"%>
<%@page import="com.tech.blog.dao.PostDao"%>
<%@page import="com.tech.blog.entities.Post"%>
<%@page import="com.tech.blog.helper.ConnectionProvider"%>
<%@page import="com.tech.blog.entities.User"%>
<%@page errorPage="error_page.jsp" %>
<%

    User user = (User) session.getAttribute("currentUser");
    if (user == null) {
        response.sendRedirect("Login_Page.jsp");
    }

%>
<%    int postId = Integer.parseInt(request.getParameter("post_id"));

    PostDao d = new PostDao(ConnectionProvider.getConnection());
    Post p = d.getPostByPostId(postId);


%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title><%= p.getpTitle()%> || TechBlog by Arshad Ashrafi</title>

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
        <link href="css/MyStyle.css" rel="stylesheet" type="text/css"/>
        <script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">



        <style>
            .post-title{
                font-weight: 100;
                font-size: 30px;


            }
            .post-content{
                font-weight: 100;
                font-size: 25px;
            }

            .post-date{
                font-style: italic;
                font-weight: bold;
            }
            .post-user-info{
                font-size: 20px;


            }
            .row-user{
                border: 1px solid black;
                padding-top: 15px;
            }

            body{
                background:url('img/bg.jpg');
                background-size: cover;
                background-attachment: fixed;
            }
        </style>

    <div id="fb-root"></div>
    <script async defer crossorigin="anonymous" src="https://connect.facebook.net/en_GB/sdk.js#xfbml=1&version=v23.0&appId=APP_ID"></script>


</head>
<body>




    <!--navbar-->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="index.jsp"><span class="fa fa-asterisk"></span>TechBlog</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarSupportedContent">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link"  href="profile.jsp"><span class="fa fa-desktop"></span> Learncode with Arshad</a>
                    </li>

                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                            <span class="	fa fa-caret-square-o-down"></span> Categories
                        </a>
                        <ul class="dropdown-menu" aria-labelledby="navbarDropdown">
                            <li><a class="dropdown-item" href="#">Programming Languages</a></li>
                            <li><a class="dropdown-item" href="#">Project Implementation</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item" href="#">Data structure</a></li>
                        </ul>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link" href="#"><span class="	fa fa-address-book-o"></span> Contacts</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#" data-bs-toggle="modal" data-bs-target="#add-post-modal"><span class="fa fa-commenting"></span> Blog</a>
                    </li>


                </ul>
                <ul class="navbar-nav mr-right">
                    <li class="nav-item">
                        <a class="nav-link" href="#!" data-bs-toggle="modal" data-bs-target="#profile-modal" ><span class="	fa fa-user-circle" " "></span> <%=user.getName()%></a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="LogoutServlet"><span class="fa fa-user-plus" ></span>  Logout</a>
                    </li>
                </ul>

            </div>
        </div>
    </nav>
    <!--end of navbar-->



    <!--main content of body-->


    <div class="container my-4">
        <div class="row">
            <div class="col-md-8 offset-md-2">

                <div class="card shadow-lg">
                    <!-- Card Header -->
                    <div class="card-header bg-dark text-white">
                        <h4 class="post-title"><%= p.getpTitle()%></h4>
                    </div>

                    <!-- Card Body -->
                    <div class="card-body text-center">
                        <!-- Thumbnail Image -->
                        <img src="blog_pics/<%= p.getpPic()%>" 
                             class="card-img-top my-2"
                             style="max-width: 100%; max-height: 400px; object-fit: contain;">

                        <div class="row my-3 row-user">
                            <div class="col-md-8">


                                <% userdao ud = new userdao(ConnectionProvider.getConnection());%>
                                <p class="post-user-info"> <a href="#!"><%=ud.getUserByUserId(p.getUserId()).getName()%></a> Has poted this blog</p>

                            </div>
                            <div class="col-md-4">
                                <p class="post-date"> <%= DateFormat.getDateTimeInstance().format(p.getpDate())%></p>

                            </div>

                        </div>

                        <!-- Blog Content -->
                        <p class=" post-content mt-3 text-start"><%= p.getpContent()%></p>

                        <!-- Blog Code (Optional) -->
                        <% if (p.getpCode() != null && !p.getpCode().trim().isEmpty()) {%>
                        <div class="post-code">
                            <pre class="bg-light p-2 rounded text-start"><%= p.getpCode()%></pre>
                        </div>
                        <% }%>
                    </div>

                    <!-- Card Footer -->
                    <div class="card-footer bg-dark text-center">
                        <%
                            LikeDao ld = new LikeDao(ConnectionProvider.getConnection());

                        %>

                        <a href="#!" onclick="doLike(<%=p.getPid()%>,<%=user.getId()%>)" class="btn btn-outline-light btn-sm mx-2">
                            <i class="fa fa-thumbs-o-up"></i> <span class="like-counter"><%=  ld.countLikeOnPost(p.getPid())%></span>
                        </a>
                        <a href="#!" class="btn btn-outline-light btn-sm mx-2">
                            <i class="fa fa-commenting-o"></i> <span>100</span>
                        </a>
                    </div>

<!--                    <div class="card-footer">

                        <script async src="https://talk.hyvor.com/embed/embed.js" type="module"></script>
                        <hyvor-talk-comments
                            website-id="14112"
                            page-id=""
                            ></hyvor-talk-comments>
                    </div>-->
                </div>

            </div>
        </div>
    </div>



    <!--end of main ocntent of body-->








    <!--start of profile-->


    <div class="modal fade" id="profile-modal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header bg-dark text-white">
                    <h5 class="modal-title" id="exampleModalLabel">Tech Blog</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="container text-center">
                        <img src="pics/<%= user.getProfile()%>" class="img-fluid" style="border-radius: 50% ; max-width:200px;">

                        <h5 class="model-title mt-3" id="exampleModelLabel"><%= user.getName()%></h5>

                        <!--details-->
                        <div id="profile-details">
                            <table class="table">

                                <tbody>
                                    <tr>
                                        <th scope="row">ID :</th>
                                        <td><%= user.getId()%></td>

                                    </tr>
                                    <tr>
                                        <th scope="row">Email :</th>
                                        <td><%=user.getEmail()%></td>

                                    </tr>
                                    <tr>
                                        <th scope="row">Gender :</th>
                                        <td><%= user.getGender()%></td>

                                    </tr>
                                    <tr>
                                        <th scope="row">Status :</th>
                                        <td><%= user.getAbout()%></td>

                                    </tr>
                                    <tr>
                                        <th scope="row">Registered On :</th>
                                        <td><%= user.getDateTime().toString()%></td>

                                    </tr>
                                </tbody>
                            </table>
                        </div>


                        <!--edit profile-->

                        <div id="profile-edit" style="display:none;">
                            <h2 class="mt-2">Please Edit Carefully</h2>
                            <form  action="EditServlet" method="post" enctype="multipart/form-data">
                                <table class="table">
                                    <tr>
                                        <td>ID :</td>
                                        <td> <%= user.getId()%></td>
                                    </tr>
                                    <tr>
                                        <td>Name :</td>
                                        <td> <input type="text" class="form-control" name="user_name" value="<%= user.getName()%>"</td>
                                    </tr>

                                    <tr>
                                        <td>Email :</td>
                                        <td> <input type="email" class="form-control" name="user_email" value="<%= user.getEmail()%>"</td>
                                    </tr>
                                    <tr>
                                        <td>Password :</td>
                                        <td> <input type="password" class="form-control" name="user_password" value="<%= user.getPassword()%>"</td>
                                    </tr>
                                    <tr>
                                        <td>Gender :</td>
                                        <td><%= user.getGender().toUpperCase()%></td>
                                    </tr>
                                    <tr>
                                        <td>About :</td>
                                        <td> <textarea rows="3" class="form-control" name="user_about" ><%= user.getAbout()%>
                                            </textarea></td>
                                    </tr>
                                    <tr>
                                        <td>New profile pic :</td>
                                        <td><input type="file" name="image" class="form-control"></td>
                                    </tr>

                                </table>
                                <div class="container">
                                    <button type="submit" class="btn btn-outline-primary bg-dark text-white">
                                        Save
                                    </button>
                                </div>
                            </form>

                        </div>

                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button id="edit-profile-button"  type="button" class="btn btn-primary bg-dark">Edit</button>
                </div>
            </div>
        </div>
    </div>
    <!--end of profile-->

    <!--Post Modal -->
    <div class="modal fade" id="add-post-modal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="exampleModalLabel">Provide Your Blog Details..</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body" " >

                    <form  id="add-post-form" action="AddPostServlet" method="post" enctype="multipart/form-data">
                        <div class="form-group">


                            <select class="form-control" name="cid">
                                <option selected disabled> ---select categories--</option>
                                <%
                                    PostDao postd = new PostDao(ConnectionProvider.getConnection());
                                    ArrayList<category> list = postd.getAllCategories();
                                    for (category c : list) {
                                %>
                                <option value="<%=c.getCid()%>">  <%= c.getName()%></option>
                                <%

                                    }
                                %>

                            </select>
                        </div>
                        <br>

                        <div class="form-group">
                            <input  name="pTitle"type="text" placeholder="Enter Blog Title" class="form-control"/>
                        </div>
                        <br>
                        <div class="form-group">
                            <textarea  name="pContent"class="form-control" style="height:100px;" placeholder="Enter Blog Content"></textarea>
                        </div>
                        <div class="form-group">
                            <textarea name="pCode" class="form-control" style="height:100px;" placeholder="Enter your program (if any)"></textarea>
                        </div>
                        <div class="form-group">
                            <label>Select your pic..</label>
                            <br>
                            <input  name="pic"type="file" >
                        </div>
                        <br>

                        <div class="container text-center ">
                            <button type="submit" class="btn bg-dark"style="color: white;">Post</button>
                        </div>
                    </form>
                </div>

            </div>
        </div>
    </div> 

    <!--end post modal-->






    <!--javaScript-->
    <script src="https://code.jquery.com/jquery-3.7.1.min.js" integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo=" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous"></script>
    <script src="js/myjs.js" type="text/javascript"></script>   

    <script>
                            $(document).ready(function ()
                            {
                                let editStatus = false;



                                $('#edit-profile-button').click(function () {
                                    if (editStatus == false) {
                                        $("#profile-details").hide();
                                        $("#profile-edit").show();
                                        editStatus = true;
                                        $(this).text("Back");
                                    } else {
                                        $("#profile-details").show();
                                        $("#profile-edit").hide();
                                        editStatus = false;
                                        $(this).text("Edit");
                                    }


                                });
                            });

    </script>

    <!--now add post js-->
    <script>
        $(document).ready(function () {
            $("#add-post-form").on("submit", function (event) {
                event.preventDefault();   // stop default form submit
                console.log("form submitted...");

                let form = new FormData(this);

                $.ajax({
                    url: "AddPostServlet",
                    type: "POST",
                    data: form,

                    success: function (data, textStatus, jqXHR) {
                        //success..
                        console.log("Server Response:", data);
                        if (data.trim() === "done")
                        {
                            swal("Good job!", "blog saved successfully", "success").then(() => {
                                // ✅ Close the modal after clicking OK
                                $("#add-post-modal").modal("hide");
                                // ✅ Reset the form
                                $("#add-post-form")[0].reset();
                            });
                        } else {
                            swal("not submitted!", "Something went wrong try again..", "error");
                        }

                    },
                    error: function (jqXHR, textStatus, errorThrown) {
//                            console.error("Error:", textStatus, errorThrown);
                        swal("not submitted!", "Something went wrong try again..", "error");
                    },
                    processData: false,
                    contentType: false
                });
            });
        });
    </script>



</body>
</html>
