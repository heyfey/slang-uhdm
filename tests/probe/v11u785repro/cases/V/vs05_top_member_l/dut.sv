// § ternArmSelLhsTop785v: a top module's ternary arm, Lhs `st.a`
module top #(parameter int K = 1) (output logic [7:0] y);
  struct packed { logic [15:0] a; logic [15:0] b; } st;
  assign st.a = (K == 1) ? (4 < 5) : 32'd0;
  assign y = 8'd0;
endmodule
