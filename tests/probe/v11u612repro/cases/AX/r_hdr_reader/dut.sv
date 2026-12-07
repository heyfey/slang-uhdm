module top #(parameter int A = 5, B = 3, P = A -> B, Q = P + 1) (output int o);
  assign o = Q;
endmodule
