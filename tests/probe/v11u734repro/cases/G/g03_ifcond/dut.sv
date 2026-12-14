package p;
  typedef logic [3:0] nib_t;
  parameter nib_t On = 4'h5;
endpackage
module dut import p::*; (input logic [3:0] x, output logic a);
  always_comb begin
    if (x == On) a = 1'b1;
    else a = 1'b0;
  end
endmodule
