//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output reg [5:0] state     //6-bits to represent the highest number 59
);
   
   always @(posedge clk or posedge rst) begin
		if (rst)
			state <= 6'b0;
		else if (en)
			state <= (state == 6'b111011) ? 6'b0 : state + 1'b1;			
	end	

   
endmodule




