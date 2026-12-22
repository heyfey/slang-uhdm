// § ternArmSelLhsTop785v: a top module's ternary arm, Lhs `mem[1]`
module top #(parameter int K = 1) (output logic [7:0] y);
  logic [31:0] mem [2];
  assign mem[1] = (K == 1) ? (8'd7 + 8'd9) : 32'd0;
  assign y = 8'd0;
endmodule
