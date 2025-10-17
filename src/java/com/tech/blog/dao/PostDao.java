package com.tech.blog.dao;

import com.tech.blog.entities.Post;
import com.tech.blog.entities.category;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PostDao {

    Connection con;

    public PostDao(Connection con) {
        this.con = con;
    }

    // get all category code
    public ArrayList<category> getAllCategories() {
        ArrayList<category> list = new ArrayList<>();

        try {
            String q = "select * from categories";
            Statement stm = con.createStatement();
            ResultSet set = stm.executeQuery(q);

            while (set.next()) {
                int cid = set.getInt("cid");
                String name = set.getString("name");
                String description = set.getString("description");
                category c = new category(cid, name, description);
                list.add(c);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;

    }

    /// to save post
    public boolean savePost(Post p) {
        boolean f = false;
        try {
            String q = "insert into posts(pTitle,pContent,pCode,pPic,catId,userId) values(?,?,?,?,?,?)";
            PreparedStatement pst = con.prepareStatement(q);
            pst.setString(1, p.getpTitle());
            pst.setString(2, p.getpContent());
            pst.setString(3, p.getpCode());
            pst.setString(4, p.getpPic());
            pst.setInt(5, p.getCatId());
            pst.setInt(6, p.getUserId());
            pst.executeUpdate();
            f = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;

    }

//    get all the post 
    public List<Post> getAllPost() {
        //fetch all the post

        List<Post> list = new ArrayList<>();
        try {
            PreparedStatement p = con.prepareStatement("select * from posts order by pid");
            ResultSet set = p.executeQuery();

            while (set.next()) {

                int pid = set.getInt("pid");
                String pTitle = set.getString("pTitle");
                String pContent = set.getString("pContent");
                String pCode = set.getString("pCode");
                String pPic = set.getString("pPic");

                Timestamp pDate = set.getTimestamp("pDate");
                int catId = set.getInt("catId");
                int userId = set.getInt("userId");
                Post post = new Post(pid, pTitle, pContent, pCode, pPic, pDate, catId, userId);
                list.add(post);

            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    //get all post from id
    public List<Post> getPostByCatId(int catId) {
        List<Post> list = new ArrayList<>();

        try {
            PreparedStatement p = con.prepareStatement("select * from posts where catId=?");
            p.setInt(1, catId);
            ResultSet set = p.executeQuery();

            while (set.next()) {

                int pid = set.getInt("pid");
                String pTitle = set.getString("pTitle");
                String pContent = set.getString("pContent");
                String pCode = set.getString("pCode");
                String pPic = set.getString("pPic");

                Timestamp pDate = set.getTimestamp("pDate");

                int userId = set.getInt("userId");
                Post post = new Post(pid, pTitle, pContent, pCode, pPic, pDate, catId, userId);
                list.add(post);

            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public Post getPostByPostId(int postId) {
        Post post = null;

        String q = "select * from posts where pid=?";

        try {
            PreparedStatement p = this.con.prepareStatement(q);
            p.setInt(1, postId);

            ResultSet set = p.executeQuery();

            if (set.next()) {

                int pid = set.getInt("pid");
                String pTitle = set.getString("pTitle");
                String pContent = set.getString("pContent");
                String pCode = set.getString("pCode");
                String pPic = set.getString("pPic");

                Timestamp pDate = set.getTimestamp("pDate");
                int catId=set.getInt("catId");

                int userId = set.getInt("userId");
                post = new Post(pid, pTitle, pContent, pCode, pPic, pDate, catId, userId);

            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return post;

    }

}
