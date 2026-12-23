module sub (input logic [6:0] s, output logic h);
  assign h = s[0];
endmodule
module top #(parameter int K = 1) (input logic [6:0] a, b, output logic h);
  if (K > 0) begin : gi
    sub u (.s(K == 1 ? a : b), .h(h));
  end
endmodule
