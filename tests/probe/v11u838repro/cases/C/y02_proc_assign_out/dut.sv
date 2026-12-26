module top(input logic a, output enum logic [1:0] {A, B} st);
  always_comb if (a) st = A; else st = B;
endmodule
