module top(input a, output y);
  parameter d = 3;
  not #(1.5) n0 (y, a);
endmodule
