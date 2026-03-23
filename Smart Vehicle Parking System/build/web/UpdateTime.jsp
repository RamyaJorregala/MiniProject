<html>
    <body>
    <form action="UpdateTime1.jsp" method="post">
        <style>
            body {
                margin: 0;
        height: 100vh;
        display: flex;
        justify-content: center; /* Horizontal center */
        align-items: center;     /* Vertical center */
  background: linear-gradient(-45deg, #008585,#e4d3fc,#acdbdf,#7b6992);
  background-size: 400% 400%;
  animation: gradientBG 15s ease infinite;
}

@keyframes gradientBG {
  0% {background-position: 0% 50%;}
  50% {background-position: 100% 50%;}
  100% {background-position: 0% 50%;}
}
button {
  background: linear-gradient(135deg, #6e8efb, #a777e3);
  color: white;
  border: none;
  padding: 12px 25px;
  font-size: 16px;
  border-radius: 30px;
  cursor: pointer;
  transition: 0.3s;
}

button:hover {
  background: linear-gradient(135deg, #a777e3, #6e8efb);
  transform: scale(1.05);
}
input[type="text"], textarea {
  width: 100%;
  padding: 10px 15px;
  font-size: 16px;
  border: 2px solid #ccc;
  border-radius: 8px;
  transition: 0.3s;
  box-sizing: border-box;
}

input[type="text"]:focus, textarea:focus {
  border-color: #6e8efb;
  outline: none;
  box-shadow: 0 0 5px rgba(110, 142, 251, 0.5);
}


        </style>
        <table align="center">
            <tr>
        <td>BOOKING ID</td>
        <%
        String  bid=request.getQueryString();
        %>
        <td><input type="text" name="bid" value="<%=bid%>" readonly></td>
    </tr>
    <tr>
    <tr>
      <td>EXPIRY TIME</td>
     <td><input type="time" name="exptime" placeholder="Expiry Time"></td>
    </tr>
    <tr>
        <td></td>
        <td><button type="submit">Submit</button></td>
        </tr>
        </table>
</form>
    </body>
</html>