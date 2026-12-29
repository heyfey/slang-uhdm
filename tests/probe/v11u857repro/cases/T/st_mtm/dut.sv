module top(input a, output y);
  parameter d = 3;
  reg x;
  initial #(1:2:3) x = 1'b1;
  assign y = x;
endmodule
