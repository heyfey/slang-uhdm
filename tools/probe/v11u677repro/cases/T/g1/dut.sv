package p;
  parameter logic [7:0] A = 1;
endpackage
module top(output int o);
  import p::*;
  if (1) begin : g
    localparam G = A;
  end
  assign o = 0;
endmodule
