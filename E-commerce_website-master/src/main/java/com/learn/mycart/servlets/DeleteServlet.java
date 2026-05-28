package com.learn.mycart.servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.learn.mycart.entities.Category;
import com.learn.mycart.entities.Product;
import com.learn.mycart.helper.FactoryProvider;

@WebServlet("/DeleteServlet")
public class DeleteServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String type = request.getParameter("type");
        int id = Integer.parseInt(request.getParameter("id"));

        Session hsession = FactoryProvider.getFactory().openSession();
        Transaction tx = hsession.beginTransaction();

        try {

            if (type.equals("product")) {
                Product p = hsession.get(Product.class, id);
                if (p != null) {
                    hsession.delete(p);
                }
            } 
            else if (type.equals("category")) {
                Category c = hsession.get(Category.class, id);
                if (c != null) {
                    hsession.delete(c);
                }
            }

            tx.commit();

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            hsession.close();
        }

        response.sendRedirect("admin.jsp");
    }
}