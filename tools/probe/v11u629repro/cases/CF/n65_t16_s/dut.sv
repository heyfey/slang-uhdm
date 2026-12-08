module top;
  parameter int P = 200;
  parameter int Q = 3;
  parameter int W = 8;
  logic [16-1:0] o;
  assign o = 65'(P) - 1;
endmodule
