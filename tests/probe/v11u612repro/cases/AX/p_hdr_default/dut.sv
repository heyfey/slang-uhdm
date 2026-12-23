module top #(parameter int A = 5, parameter int B = 3, parameter int P = A -> B) (output int o);
  assign o = P;
endmodule
