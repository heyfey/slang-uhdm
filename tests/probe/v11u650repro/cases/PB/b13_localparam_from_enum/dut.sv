package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
module dut import opc::*; #(localparam int N = ST) (input logic [7:0] ra [N], output logic [7:0] w);
  assign w = ra[0];
endmodule
