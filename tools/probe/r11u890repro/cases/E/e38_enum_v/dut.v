module top(output [1:0] b);
  enum logic [1:0] {A, B} e;
  assign b = e;
endmodule
