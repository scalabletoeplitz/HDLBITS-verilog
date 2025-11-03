module top_module(
    input clk,
    input load,
    input [255:0] data,
    output [255:0] q ); 

    reg [323:0] insert_data;  // 18*18 matrix
    wire [255:0] q_updated;    // 16*16 matrix
    integer i, j, neighbour_alive;

    always @(*)
        begin 
            
            // get the data and then put into 18*18 (324-bit vector) matrix
			insert_data[17:0] = {q[240],q[255:240],q[255]};
			insert_data[323:306] = {q[0],q[15:0],q[15]};
            
            
            // due to the declatation order of insert_data is [323~0]
            // insert_data[i*18 +:18] -> insert_data[35:18] where i = 1
			for(i=1;i<17;i=i+1) begin
				insert_data[i*18 +:18] = {q[(i-1)*16],q[(i-1)*16 +: 16],q[i*16-1]};                
			end
            
            // i = row, j = colmun
            for(i=0;i<16;i=i+1) begin		
                for(j=0;j<16;j=j+1) begin
                    
                    //  q[0](in 16x16 matrix) = q[19](in 18x18 matrix)
                    //  In 18x18 matrix: q[0]   q[1]   q[2] 
                    //	 		    	 q[18]	       q[20]
                    //	 		    	 q[36]  q[37]  q[38]
              		//  neighbour_alive: calculates how many "alive" between q0-2, q18, q20, q36-38. 
                    neighbour_alive = insert_data[i*18+j+1-1]     +insert_data[i*18+j+1]      + insert_data[i*18+j+1+1] +
                    				  insert_data[(i+1)*18+j+1-1]                             + insert_data[(i+1)*18+j+1+1] +
                    				  insert_data[(i+2)*18+j+1-1] + insert_data[(i+2)*18+j+1] + insert_data[(i+2)*18+j+1+1];
                    
                    
                    if(neighbour_alive <= 1 || neighbour_alive >=4)  // cell becomes "0".
                        q_updated[i*16+j] = 0;
                    else if(neighbour_alive == 3)  // cell becomes "1".
                        q_updated[i*16+j] = 1;
                    else
                        q_updated[i*16+j] = q[i*16+j]; // cell doesn't change.
                end             
            end
        end
	
    always@(posedge clk)begin 
        if(load)
            q <= data;
        else 
            q <= q_updated;
    end
         
    
endmodule
