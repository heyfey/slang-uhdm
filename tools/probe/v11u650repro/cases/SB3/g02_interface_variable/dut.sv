package opc;
  typedef enum logic [3:0] { NOP = 'h1, LD = 'h3, ST, JMP } op_t;
endpackage
interface bus import opc::*; ();
  logic [7:0] x [LD];
endinterface
module dut (output logic [7:0] w);
  bus b();
  assign w = b.x[0];
endmodule
