model VehicleDigitalTwin1

global {
	
	list<string> ingredients;
	
	list<string> factories;
	
	list<string> products;
	
	int vehicle_lifespan;
	
	float damage_probability min: 0.0 max: 1.0;
	
	map<string, float> social_stock;
	
	map<string, int> social_wealth;
	
	map<string, float> recycling_ratio;
	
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
	
	string unit_type;
	
	list<string> input_materials;
	
	map<string, float> input_quantities;
	
	list<string> output_products;
	
} 

species factory parent: industry{
	
	list<string> clients;
	
	map<string, int> clients_reservation;
	
	map<string, int> clients_solution;
	
	action take_order(){
		
	}
	
	action allocate(){
		
	}
	
	action produce(){
		
	}
	
	action deliver(){
		
	}
	
	reflex work{
		
	}
	
}

species company parent: industry{
	
	list<string> equipments;
	
	map<string, int> equipment_stock;
	
	int max_producibility;
	

}
