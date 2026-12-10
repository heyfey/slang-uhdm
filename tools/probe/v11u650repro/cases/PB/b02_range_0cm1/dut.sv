package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
module dut import opc::*; (input logic [7:0] rf [0:ST-1], output logic [7:0] w);
  assign w = rf[0];
endmodule
