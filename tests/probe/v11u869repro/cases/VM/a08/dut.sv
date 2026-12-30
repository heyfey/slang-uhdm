module top(input logic [3:0] x, output int z);
  assign z = x matches {2'b01, 2'b10} ? 0 : 2;
endmodule
