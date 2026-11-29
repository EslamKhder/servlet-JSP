package com.service;

import java.util.List;

import com.model.Item;

public interface ItemService {

boolean addItem(Item item);
	
	boolean updateItem(Item item);
	
	Item getItemById(Long id);
	
	List<Item> getItems();
	
	boolean removeItemById(Long id);
	
	
}
