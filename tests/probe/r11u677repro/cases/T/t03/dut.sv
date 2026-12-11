module top(output int o);
  parameter logic [2:0] A = 3'h1;
  parameter P = A;
  assign o = P;
endmodule
