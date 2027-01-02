module top(output [1:0] b);
  struct packed { logic p; logic q; } s;
  assign b = s;
endmodule
