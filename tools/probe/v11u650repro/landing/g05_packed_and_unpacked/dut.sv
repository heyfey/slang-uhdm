package opc;
  typedef enum logic [3:0] { NOP = 'h1, LD = 'h3, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic w);
  logic [LD:0] x [LD];
  assign w = x[0][0];
endmodule
