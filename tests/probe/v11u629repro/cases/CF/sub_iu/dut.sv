module top;
  parameter int unsigned P = 200;
  parameter int unsigned Q = 3;
  parameter int W = 8;
  logic [16-1:0] o;
  assign o = 8'(P) - 8'd1;
endmodule
