package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
package q;
  parameter int K = 7;
endpackage
import p::K;
import p::*;
module leaf #(parameter int W = K)(output logic [W-1:0] o);
  assign o = '0;
endmodule
module top(output int o);
  for (genvar i = 0; i < 3; i++) begin : g
    logic [K-1:0] w;
    leaf u(w);
  end
  if (L > 1) begin : h
    leaf #(L) u2();
  end
  assign o = 1;
endmodule
