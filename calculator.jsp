<html>

<body>

    <h2>Calculator</h2>

    <form method="post">
        Number1: <input type="text" name="num1"><br><br> Number2: <input type="text" name="num2"><br><br> symbol:

        <select name="op">
<option value="add">+</option>
<option value="sub">-</option>
<option value="mul">*</option>
<option value="div">/</option>
</select>

        <input type="submit" value="Calculate">
    </form>


    <%
String n1=request.getParameter("num1");
String n2=request.getParameter("num2");
String op=request.getParameter("op");

if(n1!=null && n2!=null)
{
double a=Double.parseDouble(n1);
double b=Double.parseDouble(n2);
double r=0;

if(op.equals("add")) r=a+b;
else if(op.equals("sub")) r=a-b;
else if(op.equals("mul")) r=a*b;
else if(op.equals("div")) r=a/b;

out.println("n1: " + n1 + ", n2: " + n2 + ", Result = " + r);
}
%>

</body>

</html>