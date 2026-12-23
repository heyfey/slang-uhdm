package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  typedef logic [7:0] arr_t [ST];
  arr_t x;
  assign x[0] = 1;
  assign w = x[0];
endmodule
