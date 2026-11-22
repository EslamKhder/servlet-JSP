package com.service;

import java.util.List;

import com.model.Item;

public interface ItemService {

	List<Item> getItems();
	
	Item getItem(Long id);
	
	boolean addItem(Item item);
	
	boolean updateItem(Item item);
	
	boolean deleteItem(Long id);
	
	
}
