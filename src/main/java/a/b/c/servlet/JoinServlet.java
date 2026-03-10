package a.b.c.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.time.LocalDate;

public class JoinServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullname = request.getParameter("fullname");
        String age = request.getParameter("age");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String plan = request.getParameter("plan");

        try {

            Class.forName("org.postgresql.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:postgresql://localhost:5432/stfitness",
                    "postgres",
                    "8208"
            );

            // membership start date
            LocalDate startDate = LocalDate.now();
            LocalDate endDate = startDate;

            // membership expiry calculation
            if(plan.contains("1")) {
                endDate = startDate.plusMonths(1);
            }
            else if(plan.contains("3")) {
                endDate = startDate.plusMonths(3);
            }
            else if(plan.contains("6")) {
                endDate = startDate.plusMonths(6);
            }
            else if(plan.contains("12")) {
                endDate = startDate.plusMonths(12);
            }

            String sql = "INSERT INTO members(fullname,age,phone,email,plan,start_date,end_date) VALUES (?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, fullname);
            ps.setInt(2, Integer.parseInt(age));
            ps.setString(3, phone);
            ps.setString(4, email);
            ps.setString(5, plan);
            ps.setDate(6, java.sql.Date.valueOf(startDate));
            ps.setDate(7, java.sql.Date.valueOf(endDate));

            int i = ps.executeUpdate();

            if(i > 0) {

                HttpSession session = request.getSession();
                session.setAttribute("user", fullname);

                response.sendRedirect("index.jsp");

            }

            con.close();

        } catch(Exception e) {

            e.printStackTrace();

        }

    }
}