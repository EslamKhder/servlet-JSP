package com.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import java.util.Objects;

import javax.annotation.Resource;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.sql.DataSource;

import com.model.Item;
import com.service.ItemService;
import com.service.impl.ItemServiceImpl;

//http://localhost:8080/item-service-912/ItemController?action=showItems
//http://localhost:8080/item-service-912/ItemController?action=showItem
//http://localhost:8080/item-service-912/ItemController?action=addItem
//http://localhost:8080/item-service-912/ItemController?action=editItem
//http://localhost:8080/item-service-912/ItemController?action=deleteItem
//http://localhost:8080/item-service-912/ItemController?action=ssda
//http://localhost:8080/item-service-912/ItemController

@WebServlet("/ItemController")
public class ItemController extends HttpServlet {
	
	@Resource(name = "jdbc/item")
	private DataSource dataSource;
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			String action = request.getParameter("action");
			
			if (Objects.isNull(action)) {
				action = "showItems";
			}
			
			switch (action) {
				case "showItems":
					showItems(request, response);
					break;
	
				case "showItem":
					showItem(request, response);
					break;
				
				case "addItem":
					addItem(request, response);
					break;
	
				case "editItem":
					editItem(request, response);
					break;
	
				case "deleteItem":
					deleteItem(request, response);
					break;
				
				default:
					showItems(request, response);
					
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}


	private void deleteItem(HttpServletRequest request, HttpServletResponse response) {
		// TODO Auto-generated method stub
		
	}

	private void editItem(HttpServletRequest request, HttpServletResponse response) {
		// TODO Auto-generated method stub
		
	}

	private void addItem(HttpServletRequest request, HttpServletResponse response) {
		// TODO Auto-generated method stub
		
	}

	private void showItem(HttpServletRequest request, HttpServletResponse response) {
		// TODO Auto-generated method stub
		
	}

	private void showItems(HttpServletRequest request, HttpServletResponse response) throws SQLException {
		
		// GET DATA .......
		ItemService itemService = new ItemServiceImpl(dataSource);
		List<Item> items = itemService.getItems();
		
		// TODO front-end 
	}

}
