module top(input a, output y);
  parameter d = 3;
  not #(d) n0 (y, a);
endmodule
