module instr_decoder (
    input [31:0] instr,
    output reg [4:0]  rs1,
    output reg [4:0]  rs2,
    output reg [4:0]  rd,
    output reg [2:0]  funct3,     // load/store size or branch condition
    output reg [3:0]  alu_op,     // ALU operation code (the same codes as cvr32_alu)
    output reg [1:0]  a_sel,      // ALU operand A: 0 = rs1, 1 = PC, 2 = zero
    output reg b_imm,      // ALU operand B: 1 = immediate, 0 = rs2
    output reg reg_write,
    output reg [1:0]  wb_sel,     // value written to rd: 0 = ALU, 1 = load data, 2 = PC + 4
    output reg mem_read,
    output reg mem_write,
    output reg is_branch,
    output reg is_jal,
    output reg is_jalr
);
//no clock so purely combinational
always @(*) begin
	//do one big case statement for all the opcodes that drive the control signals
	//aluop asel and bimm could latch so drive to 0 as default maybe
	rs1       = instr[19:15];
    rs2       = instr[24:20];
    rd        = instr[11:7];
    funct3    = instr[14:12];
	alu_op = 0;
	a_sel = 0;
	wb_sel = 0;
    b_imm = 0;
	reg_write = 0;
	mem_read = 0;
	mem_write = 0;
	is_branch = 0;
	is_jal = 0;
	is_jalr = 0;
	case(instr[6:0])
		7'b0110111: begin
			alu_op = 0;
			a_sel = 2;
			b_imm = 1;
			reg_write = 1;
			wb_sel = 0;
		end
		7'b0010111: begin
			alu_op = 0;
			a_sel = 1;
			b_imm = 1;
			reg_write = 1;
			wb_sel = 0;
		end
		7'b1101111: begin
			is_jal = 1;
			reg_write = 1;
			wb_sel = 2;
		end
		7'b1100111: begin
			is_jalr = 1;
			alu_op = 0;
			a_sel = 0;
			b_imm = 1;
			reg_write = 1;
			wb_sel = 2;
		end
		7'b1100011: begin
			is_branch = 1;
		end
		7'b0000011: begin
			mem_read = 1;
			alu_op = 0;
			a_sel = 0;
			b_imm = 1;
			reg_write = 1;
			wb_sel = 1;
		end
		7'b0100011: begin
			mem_write = 1;
			alu_op = 0;
			a_sel = 0;
			b_imm = 1;
		end
		7'b0010011: begin
			case(funct3)
				3'b000: alu_op = 0;
				3'b001: alu_op = 2;
				3'b010: alu_op = 3;
				3'b011: alu_op = 4;
				3'b100: alu_op = 5;
				3'b101: alu_op = (instr[30])? 7:6;
				3'b110: alu_op = 8;
				3'b111: alu_op = 9;
			endcase
			a_sel = 0;
			b_imm = 1;
			reg_write = 1;
			wb_sel = 0;
		end
		7'b0110011: begin
			case(funct3)
				3'b000: alu_op = (instr[30])? 1: 0;
				3'b001: alu_op = 2;
				3'b010: alu_op = 3;
				3'b011: alu_op = 4;
				3'b100: alu_op = 5;
				3'b101: alu_op = (instr[30])? 7:6;
				3'b110: alu_op = 8;
				3'b111: alu_op = 9;
			endcase
			a_sel = 0;
			b_imm = 0;
			reg_write = 1;
			wb_sel = 0;
		end
	endcase
	//for alu operation use func 3 and bit 30 to drive alu_op

end



endmodule