package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  typedef struct { logic [7:0] m [ST]; } s_t;
  s_t x;
  assign x.m[0] = 1;
  assign w = x.m[0];
endmodule
