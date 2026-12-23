module top #(parameter int A = 1, parameter int B = 0, parameter int P = A -> B)(output int o);
  assign o = P;
endmodule
