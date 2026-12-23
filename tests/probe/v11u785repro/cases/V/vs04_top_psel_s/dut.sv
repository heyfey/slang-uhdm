// § ternArmSelLhsTop785v: a top module's ternary arm, Lhs `wv[15:8]`
module top #(parameter int K = 1) (output logic [7:0] y);
  logic [31:0] wv;
  assign wv[15:8] = (K == 1) ? (3 - 5) : 32'd0;
  assign y = 8'd0;
endmodule
