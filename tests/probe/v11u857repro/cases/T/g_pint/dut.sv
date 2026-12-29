module top(input a, output y);
  parameter d = 3;
  not #(5) n0 (y, a);
endmodule
