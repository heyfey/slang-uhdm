module top(input logic a, output enum logic [1:0] {A, B} p);
  assign p = a ? A : B;
endmodule
