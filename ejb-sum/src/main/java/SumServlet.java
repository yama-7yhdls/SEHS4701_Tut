import jakarta.ejb.EJB;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;

@WebServlet("/sum")
public class SumServlet extends HttpServlet {

    // Container injects the Stateless Session Bean
    @EJB
    private SumEJB sumEJB;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int num1 = Integer.parseInt(request.getParameter("num1"));
            int num2 = Integer.parseInt(request.getParameter("num2"));

            int sum = sumEJB.SumByEJB(num1, num2);

            request.setAttribute("num1", num1);
            request.setAttribute("num2", num2);
            request.setAttribute("sum",  sum);
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid input: please enter whole numbers.");
        }

        request.getRequestDispatcher("/result.jsp").forward(request, response);
    }
}
