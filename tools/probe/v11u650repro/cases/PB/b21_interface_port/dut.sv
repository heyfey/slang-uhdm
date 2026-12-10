package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
interface bus import opc::*; (input logic [7:0] rf [ST]);
  logic [7:0] w;
  assign w = rf[0];
endinterface
module dut (output logic [7:0] w);
  logic [7:0] x [2];
  bus u (.rf(x));
  assign w = u.w;
endmodule
