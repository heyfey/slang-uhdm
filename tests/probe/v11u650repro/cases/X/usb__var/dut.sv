package opc;
  typedef enum logic [7:0] { NOP = 1, LD = 8'b0000_0110, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  logic [7:0] x [LD];
  assign w = x[0];
endmodule
