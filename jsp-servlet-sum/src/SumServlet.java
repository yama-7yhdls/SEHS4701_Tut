import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.*;

public class SumServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String input1 = request.getParameter("num1");
        String input2 = request.getParameter("num2");

        try {
            double num1 = Double.parseDouble(input1);
            double num2 = Double.parseDouble(input2);
            double sum  = num1 + num2;

            request.setAttribute("num1", num1);
            request.setAttribute("num2", num2);
            request.setAttribute("sum",  sum);
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid input: please enter valid numbers.");
        }

        request.getRequestDispatcher("/result.jsp").forward(request, response);
    }
}
