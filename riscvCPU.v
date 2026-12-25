module riscvCPU(
input clk,
input rst_n,
output reg [31:0] imem_addr,
input [31:0] imem_rdata,
input imem_ready,

output [31:0] dmem_addr,
output reg [31:0] dmem_wdata,
output reg [3:0]  dmem_wstrb,
output dmem_we,
output dmem_re,
input [31:0] dmem_rdata,
input dmem_ready


);
//this will be top level entity in quartus and if the output is wrong then im dumb and messed up in one of the modules idk

	wire [31:0] rs1_val, rs2_val, imm_val, alu_a, alu_b, alu_y, load_data, rf_wdata, pc_plus4, pc_imm_target, jalr_target, pc_target;
    wire [4:0] rs1_sig,rs2_sig,rd_sig;
    wire [2:0] funct3_sig;
    wire [3:0] alu_op_sig;
    wire [1:0] a_sel_sig, wb_sel_sig;
    wire b_imm_sig, reg_write_sig, mem_read_sig, mem_write_sig;
    wire is_branch_sig, is_jal_sig, is_jalr_sig, branch_take,redirect_sig;



    programcounter pcinst (
    .clk(clk),
    .rst_n(rst_n),
    .redirect(redirect_sig),
    .target(pc_target),
    .pc(imem_addr));


    instr_decoder decinst1(
	.instr(imem_rdata) ,	// input [31:0] instr_sig
	.rs1(rs1_sig) ,	// output [4:0] rs1_sig
	.rs2(rs2_sig) ,	// output [4:0] rs2_sig
	.rd(rd_sig) ,	// output [4:0] rd_sig
	.funct3(funct3_sig) ,	// output [2:0] funct3_sig
	.alu_op(alu_op_sig) ,	// output [3:0] alu_op_sig
	.a_sel(a_sel_sig) ,	// output [1:0] a_sel_sig
	.b_imm(b_imm_sig) ,	// output  b_imm_sig
	.reg_write(reg_write_sig) ,	// output  reg_write_sig
	.wb_sel(wb_sel_sig) ,	// output [1:0] wb_sel_sig
	.mem_read(mem_read_sig) ,	// output  mem_read_sig
	.mem_write(mem_write_sig) ,	// output  mem_write_sig
	.is_branch(is_branch_sig) ,	// output  is_branch_sig
	.is_jal(is_jal_sig) ,	// output  is_jal_sig
	.is_jalr(is_jalr_sig) 	// output  is_jalr_sig
);

    imm imminst1(.instr(imem_rdata),.imm(imm_val));
	
	
    regfile32bit regfileinst1 (
    .clk(clk),
    .ra1(rs1_sig),
    .ra2(rs2_sig),
    .rd1(rs1_val),
    .rd2(rs2_val),
    .we(reg_write_sig),
    .wa(rd_sig),
    .wd(rf_wdata));

    assign alu_a = (a_sel_sig == 2'd0) ? rs1_val : (a_sel_sig == 2'd1) ? imem_addr : 32'b0;
    assign alu_b = b_imm_sig ? imm_val : rs2_val;

    alu aluinst1(.opcode(alu_op_sig),.a(alu_a),.b(alu_b),.result(alu_y));
	
	lsu lsuinst(
    .funct3(funct3_sig),
    .byte_off(alu_y[1:0]),
    .mem_write(mem_write_sig),
    .store_data(rs2_val),
    .wstrb(dmem_wstrb),
    .wdata(dmem_wdata),
    .mem_rdata(dmem_rdata),
    .load_data(load_data)
);

	assign dmem_addr = alu_y;
	assign dmem_we = mem_write_sig;
	assign dmem_re = mem_read_sig;

	assign rf_wdata = (wb_sel_sig == 2'd1)? load_data:(wb_sel_sig == 2'd2)?pc_plus4:alu_y;
	
	branchcomparator branchinst (
    .funct3(funct3_sig),
    .a(rs1_val),
    .b(rs2_val),
    .take(branch_take)
);

	assign pc_plus4 = imem_addr + 32'd4;
	assign pc_imm_target = imem_addr + imm_val;
	assign jalr_target = {alu_y[31:1],1'b0};

	assign redirect_sig = (is_branch_sig && branch_take) || is_jal_sig || is_jalr_sig; 

	assign pc_target = is_jalr_sig ? jalr_target : pc_imm_target;


endmodule