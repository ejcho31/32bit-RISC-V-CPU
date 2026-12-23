`timescale 1ps/1ps

module alu_tb ();

reg [3:0] opcode_sig;
reg [31:0] a_sig;
reg [31:0] b_sig;
wire [31:0] result_sig;

initial begin
	opcode_sig = 0; //add
	a_sig = 600;
	b_sig = 42;
	#1
	opcode_sig = 1; //sub
	a_sig = 9999;
	b_sig = 147;
	#1
	opcode_sig = 2; //sll
	a_sig = 1111111111;
	b_sig = 16;
	#1
	opcode_sig = 3; //slt
	a_sig = -200;
	b_sig = 4;
	#1
	opcode_sig = 4; //sltu
	a_sig = 32000;
	b_sig = 100;
	#1
	opcode_sig = 5; //xor
	a_sig = 65;
	b_sig = 347;
	#1
	opcode_sig = 6; //srl
	a_sig = 224546;
	b_sig = 8;
	#1
	opcode_sig = 7; //sra
	a_sig = 346453;
	b_sig = 6;
	#1
	opcode_sig = 8; //or
	a_sig = 346346;
	b_sig = 13545768;
	#1
	opcode_sig = 9; //and
	a_sig = 234356754;
	b_sig = 24354657;


end


alu alu_inst
(
	.opcode(opcode_sig) ,	// input [3:0] opcode_sig
	.a(a_sig) ,	// input [31:0] a_sig
	.b(b_sig) ,	// input [31:0] b_sig
	.result(result_sig) 	// output [31:0] result_sig
);

endmodule
