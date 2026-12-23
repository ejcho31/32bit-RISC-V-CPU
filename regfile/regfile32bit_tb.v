`timescale 1ns/1ns
module regfile32bit_tb();

reg clk_sig;
reg [4:0] ra1_sig;
reg [4:0] ra2_sig;
wire [31:0] rd1_sig;
wire [31:0] rd2_sig;
reg we_sig;
reg [4:0] wa_sig;
reg [31:0] wd_sig;

//write to a register and then read the value at that register like 5 times 
initial begin
	//starting conditions 
	clk_sig = 1;
	ra1_sig = 0;
	ra2_sig = 0;
	we_sig = 0;
	wa_sig = 1;
	wd_sig = 0;
	//first write 300 to register 5
	#10
	we_sig = 1;
	wa_sig = 5;
	wd_sig = 300;
	ra1_sig = 5;
	//write -777 to reg 7
	#10
	wa_sig = 7;
	ra2_sig = 7;
	wd_sig = -777;
	//write 2.1bil to reg 30
	#10
	wa_sig = 30;
	ra1_sig = 30;
	wd_sig = 2147483647;
	#10
	$stop;
	
	




end

always begin
	#5 clk_sig = ~clk_sig;
end

regfile32bit regfile32bit_inst
(
	.clk(clk_sig) ,	// input  clk_sig
	.ra1(ra1_sig) ,	// input [4:0] ra1_sig
	.ra2(ra2_sig) ,	// input [4:0] ra2_sig
	.rd1(rd1_sig) ,	// output [31:0] rd1_sig
	.rd2(rd2_sig) ,	// output [31:0] rd2_sig
	.we(we_sig) ,	// input  we_sig
	.wa(wa_sig) ,	// input [4:0] wa_sig
	.wd(wd_sig) 	// input [31:0] wd_sig
);

endmodule
