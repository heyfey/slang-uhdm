package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
program prg import opc::*; (input logic [7:0] rf [ST], output logic [7:0] w);
  assign w = rf[0];
endprogram
module dut (output logic [7:0] w);
  logic [7:0] x [2];
  prg u (.rf(x), .w(w));
endmodule
