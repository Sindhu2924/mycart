package com.learn.mycart.servlets;

import java.io.File;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.learn.mycart.entities.Category;
import com.learn.mycart.entities.Product;
import com.learn.mycart.helper.FactoryProvider;

@MultipartConfig
public class ProductOperationServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String operation = request.getParameter("operation");

            if ("addcategory".equals(operation)) {

                String title = request.getParameter("catTitle");
                String desc = request.getParameter("catDescription");

                Category category = new Category();
                category.setCategoryTitle(title);
                category.setCategoryDescription(desc); // make sure getter/setter names match your entity

                Session session = FactoryProvider.getFactory().openSession();
                Transaction tx = session.beginTransaction();

                session.save(category);

                tx.commit();
                session.close();

                HttpSession httpSession = request.getSession();
                httpSession.setAttribute("message", "Category added successfully!");

                response.sendRedirect("admin.jsp"); // 🔥 IMPORTANT

            } else if ("addproduct".equals(operation)) {

                String name = request.getParameter("pName");
                String desc = request.getParameter("pDesc");
                int price = Integer.parseInt(request.getParameter("pPrice"));
                int discount = Integer.parseInt(request.getParameter("pDiscount"));
                int quantity = Integer.parseInt(request.getParameter("pQuantity"));
                int catId = Integer.parseInt(request.getParameter("catId"));

                Part part = request.getPart("pPic");
                String fileName = part.getSubmittedFileName();

                Session session = FactoryProvider.getFactory().openSession();
                Transaction tx = session.beginTransaction();

                Category category = session.get(Category.class, catId);

                Product product = new Product();
                product.setpName(name);
                product.setpDesc(desc);
                product.setpPrice(price);
                product.setpDiscount(discount);
                product.setpQuantity(quantity);
                product.setCategory(category);
                product.setpPhoto(fileName);

                session.save(product);

                tx.commit();
                session.close();

                // save image
                String path = request.getRealPath("img") + File.separator + "products" + File.separator + fileName;
                part.write(path);

                HttpSession httpSession = request.getSession();
                httpSession.setAttribute("message", "Product added successfully!");

                response.sendRedirect("admin.jsp"); // 🔥 IMPORTANT
            }

        } catch (Exception e) {
            e.printStackTrace(); // shows error in console instead of blank page
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}