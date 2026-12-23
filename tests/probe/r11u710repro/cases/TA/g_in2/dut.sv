module sub (input logic [6:0] s, output logic h);
  assign h = s[0];
endmodule
module mid #(parameter int K = 0) (input logic [6:0] a, b, output logic h);
  sub u (.s(K == 0 ? a : b + 7'd1), .h(h));
endmodule
module top (input logic [6:0] a, b, output logic [1:0] h);
  mid #(.K(0)) m0 (.a, .b, .h(h[0]));
  mid #(.K(1)) m1 (.a, .b, .h(h[1]));
endmodule
