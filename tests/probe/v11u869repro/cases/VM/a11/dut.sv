module top(input int x, input logic c, output int z);
  assign z = c ? (x matches 5 ? 1 : 3) : 2;
endmodule
