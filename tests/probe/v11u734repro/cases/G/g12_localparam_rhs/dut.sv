package p;
  typedef logic [3:0] nib_t;
  parameter nib_t On = 4'h5;
endpackage
module dut import p::*; (input logic [3:0] x, output logic a);
  logic [3:0] y;
  always_comb begin
    y = x;
    a = (y == On);
  end
endmodule
