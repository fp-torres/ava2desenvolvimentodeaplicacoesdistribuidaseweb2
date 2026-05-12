package br.com.projeto.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/calculo")
public class Calculo extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        processRequest(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        processRequest(request, response);
    }

    private void processRequest(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String val1Str = request.getParameter("valor1");
        String val2Str = request.getParameter("valor2");
        String op = request.getParameter("op");

        if (val1Str == null && val2Str == null) {
            request.getRequestDispatcher("calcula.jsp").forward(request, response);
            return;
        }

        boolean hasError = false;
        Float v1 = null;
        Float v2 = null;

        try {
            v1 = Float.parseFloat(val1Str);
        } catch (NumberFormatException | NullPointerException e) {
            request.setAttribute("erroValor1", "Valor 1 inválido");
            hasError = true;
        }

        try {
            v2 = Float.parseFloat(val2Str);
        } catch (NumberFormatException | NullPointerException e) {
            request.setAttribute("erroValor2", "Valor 2 inválido");
            hasError = true;
        }

        if (!hasError) {
            if (op.equals("/") && v2 == 0) {
                request.setAttribute("erroDivisao", "Divisão por zero");
            } else {
                float result = 0;
                switch (op) {
                    case "+": result = v1 + v2; break;
                    case "-": result = v1 - v2; break;
                    case "*": result = v1 * v2; break;
                    case "/": result = v1 / v2; break;
                }
                
                String expressao = String.format("%.6f %s %.6f = %.6f", v1, op, v2, result);
                request.setAttribute("resultado", expressao);
            }
        }

        request.getRequestDispatcher("calcula.jsp").forward(request, response);
    }
}   