package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
module dut (output logic [7:0] w);
  logic [7:0] x [3];
  sub u (.rf(x), .w(w));
endmodule
module sub import opc::*; (input logic [7:0] rf [JMP], output logic [7:0] w);
  assign w = rf[0];
endmodule
