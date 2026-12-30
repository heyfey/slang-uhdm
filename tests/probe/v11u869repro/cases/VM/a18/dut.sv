module top(input int x, input logic y, output int z);
  assign z = x matches (5) &&& y ? 0 : 2;
endmodule
