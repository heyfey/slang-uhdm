package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
module dut import opc::*; #(parameter int N = 2) (input logic [7:0] ra [ST], input logic [7:0] rb [N], output logic [7:0] w);
  assign w = ra[0] ^ rb[0];
endmodule
