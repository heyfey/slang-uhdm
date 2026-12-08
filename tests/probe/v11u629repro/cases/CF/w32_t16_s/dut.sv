module top;
  parameter int P = 200;
  parameter int Q = 3;
  parameter int W = 32;
  logic [16-1:0] o;
  assign o = W'(P) - 1;
endmodule
