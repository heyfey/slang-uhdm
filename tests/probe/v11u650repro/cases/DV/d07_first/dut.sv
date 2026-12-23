package opc;
  typedef enum logic [2:0] { NOP = 2, LD, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  logic [7:0] x [NOP];
  assign w = x[0];
endmodule
