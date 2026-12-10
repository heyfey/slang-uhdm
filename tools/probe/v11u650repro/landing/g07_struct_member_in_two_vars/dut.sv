package opc;
  typedef enum logic [3:0] { NOP = 'h1, LD = 'h3, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  typedef struct { logic [7:0] m [LD]; } s_t;
  s_t a, b;
  assign w = a.m[0] ^ b.m[0];
endmodule
