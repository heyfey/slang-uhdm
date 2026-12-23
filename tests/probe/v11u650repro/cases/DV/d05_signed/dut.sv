package opc;
  typedef enum logic signed [3:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  logic [7:0] x [ST];
  assign w = x[0];
endmodule
