package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
  class k;
    logic [7:0] x [ST];
  endclass
endpackage
module dut (output logic [7:0] w);
  assign w = 0;
endmodule
