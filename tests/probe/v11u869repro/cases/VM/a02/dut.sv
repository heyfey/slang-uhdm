module top(input logic [3:0] x, output int z);
  assign z = x matches 4'bx01z ? 0 : 2;
endmodule
