package opc;
  typedef enum logic [3:0] { NOP = 'h1, LD = 'h6, ST, JMP } op_t;
endpackage
module dut import opc::*; (input logic [7:0] x [LD], output logic [7:0] w);
  assign w = x[0];
endmodule
