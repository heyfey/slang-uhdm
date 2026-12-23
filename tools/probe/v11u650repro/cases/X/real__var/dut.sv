package opc;
  typedef enum logic [7:0] { NOP = 1, LD = $rtoi(6.0), ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  logic [7:0] x [LD];
  assign w = x[0];
endmodule
