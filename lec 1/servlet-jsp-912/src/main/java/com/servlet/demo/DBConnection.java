package com.servlet.demo;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import javax.annotation.Resource;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.sql.DataSource;

@WebServlet("/DBConnection")
public class DBConnection extends HttpServlet {
	
	@Resource(name = "jdbc/connection")
	private DataSource dataSource;
	
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		try {
			String name = request.getParameter("name"); // ?name=
			
			/*Connection connection =	dataSource.getConnection();
			String query = "SELECT * FROM ACCOUNT_912 where user_name = '" + name + "'";
			Statement statement = connection.createStatement();
			ResultSet resultSet = statement.executeQuery(query);*/
			
			Connection connection = dataSource.getConnection();
			String query = "SELECT * FROM ACCOUNT_912 WHERE USER_NAME = ?";
			PreparedStatement statement = connection.prepareStatement(query);
			statement.setString(1, name);
			
			ResultSet resultSet = statement.executeQuery();
			
			while(resultSet.next()) {
				int id = resultSet.getInt("ID");
				String username  = resultSet.getString("USER_NAME");
				Float  password = resultSet.getFloat("PASSWORD");
				
				response.getWriter().append("<h1>"  + id + "</h1>");
				response.getWriter().append("<h1>"  + username + "</h1>");
				response.getWriter().append("<h1>"  + password + "</h1>");
			}
			/*
			String id = request.getParameter("id");
			String name = request.getParameter("name");
			String age = request.getParameter("age");
			String courseName = request.getParameter("courseName");
			String coursePrice = request.getParameter("coursePrice");
			
			
			String query = "DELETE FROM HR.STUDENTS_912 WHERE id =" + id;
			Statement statement = connection.createStatement();
			statement.execute(query);
			response.getWriter().append("<h1>DELETE Success</h1>");
			
			
			String query = "UPDATE HR.STUDENTS_912 SET NAME='" + name + "', AGE=" + age + ", COURSE_NAME='" + courseName + "', COURSE_PRICE= " + coursePrice + " WHERE id=" + id;
			Statement statement = connection.createStatement();
			statement.execute(query);
			response.getWriter().append("<h1>updated Success</h1>");
			/*String query = "INSERT INTO HR.STUDENTS_912 (ID, NAME, AGE, COURSE_NAME, COURSE_PRICE) VALUES(" + id+ ", '" + name + "', " + age +", '" + courseName +"', " +coursePrice+")";
			System.out.println("----> " + query);
			
			
			
			
			
			
			/*String query = "SELECT * FROM STUDENTS_912";
			
			Statement statement = connection.createStatement();
			
			ResultSet resultSet = statement.executeQuery(query);
			
			while(resultSet.next()) {
				int id = resultSet.getInt("ID");
				String name  = resultSet.getString("NAME");
				Float  age = resultSet.getFloat("AGE");
				String courseName  = resultSet.getString("COURSE_NAME");
				Float coursePrice  = resultSet.getFloat("COURSE_PRICE");
				response.getWriter().append("<h1>"  + id + "</h1>");
				response.getWriter().append("<h1>"  + name + "</h1>");
				response.getWriter().append("<h1>"  + age + "</h1>");
				response.getWriter().append("<h1>"  + courseName + "</h1>");
				response.getWriter().append("<h1>"  + coursePrice + "</h1>");
				response.getWriter().append("<h1>----------------</h1>");
			}*/
			
			/*
			resultSet.next(); // f r
			
			int id = resultSet.getInt("ID");
			String name  = resultSet.getString("NAME");
			Float  age = resultSet.getFloat("AGE");
			String courseName  = resultSet.getString("COURSE_NAME");
			Float coursePrice  = resultSet.getFloat("COURSE_PRICE");
			response.getWriter().append("<h1>"  + id + "</h1>");
			response.getWriter().append("<h1>"  + name + "</h1>");
			response.getWriter().append("<h1>"  + age + "</h1>");
			response.getWriter().append("<h1>"  + courseName + "</h1>");
			response.getWriter().append("<h1>"  + coursePrice + "</h1>");
			response.getWriter().append("<h1>----------------</h1>");
			resultSet.next(); // s r
			
			id = resultSet.getInt("ID");
			name  = resultSet.getString("NAME");
			age = resultSet.getFloat("AGE");
			courseName  = resultSet.getString("COURSE_NAME");
			coursePrice  = resultSet.getFloat("COURSE_PRICE");
			response.getWriter().append("<h1>"  + id + "</h1>");
			response.getWriter().append("<h1>"  + name + "</h1>");
			response.getWriter().append("<h1>"  + age + "</h1>");
			response.getWriter().append("<h1>"  + courseName + "</h1>");
			response.getWriter().append("<h1>"  + coursePrice + "</h1>");
			response.getWriter().append("<h1>----------------</h1>");
			resultSet.next(); // t r
			
			id = resultSet.getInt("ID");
			name  = resultSet.getString("NAME");
			age = resultSet.getFloat("AGE");
			courseName  = resultSet.getString("COURSE_NAME");
			coursePrice  = resultSet.getFloat("COURSE_PRICE");
			response.getWriter().append("<h1>"  + id + "</h1>");
			response.getWriter().append("<h1>"  + name + "</h1>");
			response.getWriter().append("<h1>"  + age + "</h1>");
			response.getWriter().append("<h1>"  + courseName + "</h1>");
			response.getWriter().append("<h1>"  + coursePrice + "</h1>");
			response.getWriter().append("<h1>----------------</h1>");
			*/
			
		} catch (SQLException e) {
			response.getWriter().append("<h1>EX: "  + e.getMessage() + "</h1>");
		}
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

}
