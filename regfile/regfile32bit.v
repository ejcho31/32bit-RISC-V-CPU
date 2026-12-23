module regfile32bit (
input clk,
input [4:0] ra1, //read addy 1
input [4:0] ra2, //read addy 2
output [31:0] rd1, //ra1 val
output [31:0] rd2, // ra2 val
input we, //write enable
input [4:0] wa, // write addy
input [31:0] wd //write data

);
	
reg [31:0] regfiles [31:0];

//write is a clocked block
always @(posedge clk) begin
	if(we & (wa != 0))begin
		regfiles[wa] <= wd;
	end

end

//read is combinational
assign rd1 = (ra1 == 0) ? 0 : regfiles[ra1];
assign rd2 = (ra2 == 0) ? 0 : regfiles[ra2];

endmodule
