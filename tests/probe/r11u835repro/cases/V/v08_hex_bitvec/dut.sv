module top(input bit [3:0] t, output bit [3:0] y);
  bit [3:0] x = 8'h42;
  assign y = x ^ t;
endmodule
