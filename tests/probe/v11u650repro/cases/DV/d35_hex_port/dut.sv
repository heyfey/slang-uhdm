package opc;
  typedef enum logic [3:0] { NOP = 4'h1, LD = 4'h3, ST, JMP } op_t;
endpackage
module dut import opc::*; (input logic [7:0] rf [LD], output logic [7:0] w);
  assign w = rf[0];
endmodule
