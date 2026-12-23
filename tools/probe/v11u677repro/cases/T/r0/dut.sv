package p;
  parameter A0 = 1;
  parameter logic [7:0] A1 = 1;
  parameter logic [2:0] A2 = 3'h1;
  parameter logic [2:0] A3 = 3'd5;
  parameter logic [2:0] A4 = 3'(1);
  parameter int A5 = 7;
  parameter signed [7:0] A6 = -8'sd3;
  parameter integer A7 = 9;
  parameter logic [7:0] A8 = A1 + 8'd1;
  localparam logic [3:0] A9 = 4'b1010;
endpackage
module top(output int o);
  import p::*;
  parameter P = A0;
  assign o = P;
endmodule
