package p;
  typedef logic [3:0] nib_t;
  parameter nib_t On = 4'h5;
endpackage
module dut import p::*; (input logic [3:0] x, input logic en, output logic a);
  always_latch if (en) a = (x != On);
endmodule
