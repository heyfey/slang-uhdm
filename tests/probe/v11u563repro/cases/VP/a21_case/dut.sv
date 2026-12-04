package pex;
  let sum2(x, y) = x + y;
endpackage
module top(input logic [3:0] a, b, output logic o);
  import pex::*;
  always_comb begin
    case (sum2(a, b))
      5'd3: o = 1'b1;
      default: o = 1'b0;
    endcase
  end
endmodule
