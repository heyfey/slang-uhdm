package opc;
  typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
endpackage
interface bus import opc::*; ();
  function automatic logic [7:0] f(input logic [7:0] a [ST]);
    return a[0];
  endfunction
endinterface
module dut (output logic [7:0] w);
  bus u ();
  logic [7:0] x [2];
  assign w = u.f(x);
endmodule
