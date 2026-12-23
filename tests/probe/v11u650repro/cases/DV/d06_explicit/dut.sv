package opc;
  typedef enum logic [3:0] { NOP = 1, LD = 5, ST = 9, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  logic [7:0] x [ST];
  assign w = x[0];
endmodule
