module branchcomparator(
	input [2:0] funct3,
	input [31:0] a, //rs1
	input [31:0] b, //rs2
	output reg take
);
	always @(*) begin
		case(funct3)
			3'b000: take = (a == b)? 1 : 0;
			3'b001: take = (a != b)? 1 : 0;
			3'b100: take = ($signed(a) < $signed(b)) ? 1 : 0;
			3'b101: take = ($signed(a) < $signed(b)) ? 0 : 1;
			3'b110: take = (a < b) ? 1: 0;
			3'b111: take = (a < b) ? 0: 1;
		endcase
	
	end



endmodule