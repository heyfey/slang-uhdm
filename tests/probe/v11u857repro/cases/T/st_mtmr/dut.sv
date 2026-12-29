module top(input a, output y);
  parameter d = 3;
  reg x;
  initial #(0.5:1.5:2.5) x = 1'b1;
  assign y = x;
endmodule
