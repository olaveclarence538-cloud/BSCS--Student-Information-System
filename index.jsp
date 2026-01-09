<%@ page import="java.sql.*, com.bscs.sis.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>BSCS Student Information System</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <h1>BSCS Student Information System</h1>
    <div id="search"><input type="text" id="searchInput" placeholder="Search students..."><button onclick="searchStudents()">Search</button></div>
    
    <section id="students">
        <h2>Students</h2>
        <form action="StudentServlet" method="post">
            <input type="hidden" name="action" value="add">
            <input type="text" name="name" placeholder="Name" required>
            <input type="email" name="email" placeholder="Email" required>
            <input type="number" step="0.01" name="gpa" placeholder="GPA" required>
            <button type="submit">Add Student</button>
        </form>
        <table>
            <thead><tr><th>Name</th><th>Email</th><th>GPA</th><th>Actions</th></tr></thead>
            <tbody>
                <%
                    try (Connection conn = DBConnection.getConnection();
                         Statement stmt = conn.createStatement();
                         ResultSet rs = stmt.executeQuery("SELECT * FROM students")) {
                        while (rs.next()) {
                            out.println("<tr><td>" + rs.getString("name") + "</td><td>" + rs.getString("email") + "</td><td>" + rs.getDouble("gpa") + "</td><td><button onclick=\"editStudent(" + rs.getInt("student_id") + ")\">Edit</button><button onclick=\"deleteStudent(" + rs.getInt("student_id") + ")\">Delete</button></td></tr>");
                        }
                    } catch (Exception e) { e.printStackTrace(); }
                %>
            </tbody>
        </table>
    </section>
    
    <!-- Similar sections for Courses and Enrollments -->
    
    <script src="script.js"></script>
</body>
</html>