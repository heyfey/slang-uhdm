package opc;
  typedef enum { NOP = 32'd1, LD, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  logic [7:0] x [ST];
  assign w = x[0];
endmodule
