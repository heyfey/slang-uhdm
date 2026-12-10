typedef enum logic [7:0] { NOP = 1, LD = 'h6, ST, JMP } op_t;
module dut (output logic [7:0] w);
  logic [7:0] x [LD];
  assign w = x[0];
endmodule
