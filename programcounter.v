module programcounter (
input clk,
input rst_n,//active low
input redirect,
input [31:0] target,
output reg [31:0] pc

);
//reset at makes target 0
parameter RESET_PC = 32'h0000_0000;

always @(posedge clk or negedge rst_n) begin 
	if(~rst_n)begin
		pc <= RESET_PC;
	end else if(redirect) begin
		pc <= target;
	end else begin
		pc <= pc + 32'b100;
	end
end



//testbench done on chipverify lab cuz im lazy

endmodule