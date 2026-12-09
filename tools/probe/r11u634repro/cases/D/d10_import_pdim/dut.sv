package p;
  typedef logic [1:0] be_t;
endpackage
import p::*;
module dut(output logic [3:0] y);
  if (1) begin : g
    be_t [1:0] be;
    assign be = '1;
    assign y = be;
  end
endmodule
