module top;
  parameter int P = 200;
  parameter int Q = 3;
  parameter int W = 8;
  logic [64-1:0] o;
  assign o = 33'(P) - 1;
endmodule
