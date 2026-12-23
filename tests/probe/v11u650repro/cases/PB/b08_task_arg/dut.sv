package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
module dut import opc::*; (output logic [7:0] w);
  logic [7:0] r;
  task automatic t(input logic [7:0] a [ST], output logic [7:0] y);
    y = a[0];
  endtask
  logic [7:0] x [ST];
  always_comb t(x, r);
  assign w = r;
endmodule
