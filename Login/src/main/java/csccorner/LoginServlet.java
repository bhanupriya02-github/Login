package csccorner;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
  
	 
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			PrintWriter out=response.getWriter();
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/sunita","root","Bhanu@1234");
			String n=request.getParameter("txtName");
			String p=request.getParameter("txtpwd");
			
			PreparedStatement ps=con.prepareStatement("select uname from login where uname=? and password=?");
			ps.setString(1, n);
			ps.setString(2, p);
			ResultSet rs=ps.executeQuery();
			if(rs.next()) 
			{
				request.setAttribute("username", n);
				RequestDispatcher rd = request.getRequestDispatcher("welcome.jsp");
				rd.forward(request, response);

			}
			else
				 {
				    out.println("<!DOCTYPE html>");
				    out.println("<html>");
				    out.println("<head>");
				    out.println("<meta charset='UTF-8'>");
				    out.println("<title>Login Failed</title>");
				    out.println("<style>");
				    out.println("body { font-family: Arial, sans-serif; background-color: #f8f9fa; text-align: center; padding-top: 100px; }");
				    out.println(".container { display: inline-block; background: white; padding: 40px; border-radius: 15px; box-shadow: 0px 4px 10px rgba(0,0,0,0.2); }");
				    out.println("h2 { color: #d9534f; }");
				    out.println("a { display: inline-block; margin-top: 20px; text-decoration: none; background-color: #007bff; color: white; padding: 10px 20px; border-radius: 5px; }");
				    out.println("a:hover { background-color: #0056b3; }");
				    out.println("</style>");
				    out.println("</head>");
				    out.println("<body>");
				    out.println("<div class='container'>");
				    out.println("<h2>❌ Login Failed!</h2>");
				    out.println("<p>Invalid username or password.</p>");
				    out.println("<a href='Login.jsp'>Try Again</a>");
				    out.println("</div>");
				    out.println("</body>");
				    out.println("</html>");
				}

			
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
