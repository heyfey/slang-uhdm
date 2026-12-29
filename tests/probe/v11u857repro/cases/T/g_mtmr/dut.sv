module top(input a, output y);
  parameter d = 3;
  not #(0.5:1.5:2.5) n0 (y, a);
endmodule
