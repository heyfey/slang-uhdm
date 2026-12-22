// § ternArmSelLhsTop785v: a top module's ternary arm, Lhs `wv[8 +: 8]`
module top #(parameter int K = 1) (output logic [7:0] y);
  logic [31:0] wv;
  assign wv[8 +: 8] = (K == 1) ? $clog2(100) : 32'd0;
  assign y = 8'd0;
endmodule
