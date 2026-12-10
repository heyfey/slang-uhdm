package opc;
  typedef enum logic [7:0] { NOP = 1, LD = 'h5, ST, JMP } op_t;
endpackage
module dut import opc::*; (input logic [7:0] x [ST], output logic [7:0] w);
  assign w = x[0];
endmodule
