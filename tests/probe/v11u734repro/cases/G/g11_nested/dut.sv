package p;
  typedef logic [3:0] nib_t;
  parameter nib_t On = 4'h5;
endpackage
module dut import p::*; (input logic [3:0] x, output logic a);
  always_comb a = ((x & 4'hf) == On) && (x != On);
endmodule
