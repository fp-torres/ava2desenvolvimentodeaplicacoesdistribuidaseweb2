<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Calcula</title>
    <style>
        * { box-sizing: border-box; }
        body {
            font-family: Arial, sans-serif;
            padding: 1rem;
            margin: 0;
            display: flex;
            justify-content: flex-start;
        }
        .container {
            width: 100%;
            max-width: 450px;
        }
        .form-group {
            margin-bottom: 12px;
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 10px;
        }
        .form-group label {
            width: 55px;
            font-size: 1rem;
        }
        .form-group input, .form-group select {
            padding: 4px;
            flex: 1;
            min-width: 100px;
            max-width: 150px;
        }
        .error, .resultado {
            color: red;
            font-size: 1rem;
        }
        .resultado {
            margin-top: 10px;
            margin-bottom: 10px;
        }
        button {
            padding: 4px 12px;
            cursor: pointer;
            font-size: 1rem;
        }
    </style>
</head>
<body>
    <div class="container">
        <form action="calculo" method="GET">
            <div class="form-group">
                <label for="valor1">Valor 1:</label>
                <input type="text" id="valor1" name="valor1" value="${param.valor1}">
                <span class="error">${erroValor1}</span>
            </div>
            
            <div class="form-group">
                <label for="valor2">Valor 2:</label>
                <input type="text" id="valor2" name="valor2" value="${param.valor2}">
                <span class="error">${erroValor2 != null ? erroValor2 : (erroDivisao != null ? erroDivisao : '')}</span>
            </div>

            <div class="form-group">
                <label for="op">Op:</label>
                <select id="op" name="op">
                    <option value="+" ${param.op == '+' ? 'selected' : ''}>+</option>
                    <option value="-" ${param.op == '-' ? 'selected' : ''}>-</option>
                    <option value="*" ${param.op == '*' ? 'selected' : ''}>*</option>
                    <option value="/" ${param.op == '/' ? 'selected' : ''}>/</option>
                </select>
            </div>

            <div class="resultado">
                ${resultado != null ? 'Expressão: ' : ''}${resultado}
            </div>

            <div class="form-group">
                <label></label>
                <button type="submit">Calcula</button>
            </div>
        </form>
    </div>
</body>
</html>