module top(input a, output y);
  parameter d = 3;
  reg x;
  initial #(d) x = 1'b1;
  assign y = x;
endmodule
