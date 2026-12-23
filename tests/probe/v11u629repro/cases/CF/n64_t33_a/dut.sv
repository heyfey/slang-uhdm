module top;
  parameter int P = 200;
  parameter int Q = 3;
  parameter int W = 8;
  logic [33-1:0] o;
  assign o = 64'(P) + 1;
endmodule
