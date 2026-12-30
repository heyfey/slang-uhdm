module top(input logic [7:0] x, output int z);
  assign z = x[3:0] matches 4'd5 ? 0 : 2;
endmodule
