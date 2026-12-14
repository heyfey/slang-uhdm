package p;
  typedef logic [3:0] nib_t;
  parameter nib_t On = 4'h5;
endpackage
module dut import p::*; (input logic [3:0] x, output logic a [3]);
  for (genvar k = 0; k < 3; k++) begin : g
    always_comb a[k] = (x == On);
  end
endmodule
