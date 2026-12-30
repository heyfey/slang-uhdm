module top(input int x, output int z);
  parameter int P = 5;
  assign z = x matches P ? 0 : 2;
endmodule
