module alu (
	input [3:0]opcode,
	input [31:0] a,
	input [31:0] b,
	output reg [31:0] result

);
// 0 add, 1 sub, 2 sll, 3 slt, 4 sltu, 5 xor, 6 srl, 7 sra, 8 or, 9 and
always @(*) begin
	case(opcode)
		4'b0000: result = a + b;
		4'b0001: result = a - b;
		4'b0010: result = a << b[4:0]; //only first 5 bits
		4'b0011: result = ($signed(a) < $signed(b)) ? 1 : 0; //a is less than be for signed numbers
		4'b0100: result = (a<b)? 1 : 0;//a is less than be for unsigned numbers
		4'b0101: result = a^b;
		4'b0110: result = a >> b[4:0]; //only first 5 bits
		4'b0111: result = $signed(a) >>> b[4:0]; //arithmetic shift
		4'b1000: result = a | b;
		4'b1001: result = a & b;
		default: result = 0;//default case to prevent latching
	endcase

end

//values will be truncated

endmodule
