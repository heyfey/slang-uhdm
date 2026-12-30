module top(input int x, output int z);
  localparam int L = 5;
  assign z = x matches L ? 0 : 2;
endmodule
