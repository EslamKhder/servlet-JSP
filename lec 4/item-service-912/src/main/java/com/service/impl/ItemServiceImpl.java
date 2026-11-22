package com.service.impl;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;

import javax.sql.DataSource;

import com.model.Item;
import com.service.ItemService;

public class ItemServiceImpl implements ItemService {

	private DataSource dataSource;
	
	public ItemServiceImpl(DataSource dataSource) throws SQLException {
		if (Objects.isNull(dataSource)) {
			throw new SQLException("data source must be not null");
		}
		this.dataSource = dataSource;
	}
	
	
	@Override
	public List<Item> getItems() {
		Connection connection = null;
		Statement statement = null;
		try {
			connection = dataSource.getConnection();
		    statement = connection.createStatement();
			String query = "select * from item";
			ResultSet resultSet = statement.executeQuery(query); 
			// 1 2 3 4 5
			// 5 row
			List<Item> items = new ArrayList();
			while (resultSet.next()) {
				Long id = resultSet.getLong("ID");
				String name = resultSet.getString("NAME");
				Double price = resultSet.getDouble("PRICE");
				int totalNumber = resultSet.getInt("TOTAL_NUMBER");
				Item item = new Item(id,name, price, totalNumber);
				items.add(item);
			}
			return items;
		} catch (SQLException e) {
			System.out.println("Excetion " + e.getMessage());
		} finally {
			try {
				if (Objects.nonNull(connection)) {
					connection.close();
				}
				if (Objects.nonNull(statement)) {
					statement.close();
				}
			} catch (SQLException e) {
				System.out.println("Excetion " + e.getMessage());
			}
			
		}
		return null;
	}

	@Override
	public Item getItem(Long id) {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public boolean addItem(Item item) {
		Connection connection = null;
		Statement statement = null;
		
		try {
			connection = dataSource.getConnection();  // connection open
			statement = connection.createStatement(); // statement open
			
			String query = "INSERT INTO HR.ITEM (NAME, PRICE, TOTAL_NUMBER) VALUES('" + 
								item.getName() + "', " + item.getPrice() +", " + item.getTotalNumber() + ")";
			
			statement.execute(query);
			
			return true;
		} catch (Exception exception) {
			System.out.println("ex => " + exception.getMessage());
		} finally {
			try {
				if(Objects.nonNull(connection)) {
					connection.close();
				}
				
				if(Objects.nonNull(statement)) {
					statement.close();
				}
			} catch (SQLException exception) {
				System.out.println("ex => " + exception.getMessage());
			}
		}
		
		return false;
	}

	@Override
	public boolean updateItem(Item item) {
		// TODO Auto-generated method stub
		return false;
	}

	@Override
	public boolean deleteItem(Long id) {
		// TODO Auto-generated method stub
		return false;
	}

}
