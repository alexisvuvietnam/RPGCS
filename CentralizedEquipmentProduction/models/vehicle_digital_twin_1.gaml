model VehicleDigitalTwin1

global {
	
	float step <- 1 #year;
	
	list<string> ingredients;
	
	map<string, float> ingredient_stock;
	
	list<string> equipments;
	
	map<string, int> equipment_stock;
	
	map<string, map<string, float>> equipment_recipe;
	
	list<string> products;
	
	map<string, int> product_stock;
	
	map<string, map<string, int>> product_recipe;
	
	list<string> companies;
	
	float max_deployment;
	
	int proposed_lifespan;
	
	map<string, int> proportional_rule(map<string, int> clients_reservation, int available_sum){
		
		int need_sum <- 0;
		
		loop client over: clients_reservation.keys{
			
			need_sum <- need_sum + clients_reservation[client];
					
		}
		
		map<string, int> clients_solution <- [];
		
		loop client over: clients_reservation.keys{
			
			clients_solution[client] <- floor((available_sum * clients_reservation[client]) / need_sum);
					
		}
		
		return clients_solution;
		
	}
	
	init {
		
	}
	
}

species industry {
	
	string industry_name;
	
} 

species factory parent: industry{
	
	
	
}

species company parent: industry{
	
	int max_producibility;
	
}

species product_ {
	
	string product_name;
	
	int product_lifespan <- proposed_lifespan;
	
}