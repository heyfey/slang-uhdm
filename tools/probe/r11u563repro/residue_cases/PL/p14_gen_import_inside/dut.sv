package pex;
  let sum2(x, y) = x + y;
endpackage
module top(input logic [3:0] a, b, output logic [4:0] o);
  if (1) begin : g
    import pex::*;
    assign o = sum2(a, b);
  end
endmodule
