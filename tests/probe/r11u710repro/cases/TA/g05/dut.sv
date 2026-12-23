module sub (input logic [6:0] s, output logic h);
  assign h = s[0];
endmodule
module top #(parameter int K = 0) (input logic [6:0] a, b, output logic h);
  sub u (.s(K == 0 ? a : b), .h(h));
endmodule
