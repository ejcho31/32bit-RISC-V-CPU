module lsu (
	input [2:0]  funct3,       // size and sign: 000 b, 001 h, 010 w, 100 bu, 101 hu
    input [1:0]  byte_off,     // address bits [1:0]
    input mem_write,    // this instruction is a store
    input [31:0] store_data,   // rs2
    output reg [3:0]  wstrb,        // byte enables, all zero when not storing
    output reg [31:0] wdata,        // store data placed in its byte lanes
    input [31:0] mem_rdata,    // the whole memory word read
    output reg [31:0] load_data     // the value for rd

);

    reg [31:0] shiftdata;

    always @(*) begin
        wstrb = 4'b0000;
        wdata = 32'b0;
        load_data = 32'b0;

        shiftdata = mem_rdata >> (byte_off * 8); //move byte or halfword to low bits

        if (mem_write == 1) begin
			//store instructions
            case(funct3)
                3'b000: begin
                    wstrb = 4'b0001 << byte_off;
                    wdata = {4{store_data[7:0]}};
                end
                3'b001: begin
                    wstrb = 4'b0011 << byte_off;
                    wdata = {2{store_data[15:0]}};
                end
                3'b010: begin
                    wstrb = 4'b1111;
                    wdata = store_data;
                end
                default: begin
                    wstrb = 4'b0000;
                    wdata = 32'b0;
                end
            endcase
        end else begin
			//load instructions
            case(funct3)
                3'b000: load_data = {{24{shiftdata[7]}},shiftdata[7:0]};
                3'b001: load_data = {{16{shiftdata[15]}},shiftdata[15:0]};
                3'b010: load_data = mem_rdata;
                3'b100: load_data = {24'b0,shiftdata[7:0]};
                3'b101: load_data = {16'b0,shiftdata[15:0]};
                default: load_data = 32'b0;
            endcase

        end
    end
   

endmodule