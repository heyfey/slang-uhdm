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
module top(output int o, output int q);
  import p::*;
  parameter P0 = A0;
  parameter P1 = A1;
  parameter P2 = A2;
  parameter P3 = A3;
  parameter P4 = A4;
  parameter P5 = A5;
  parameter P6 = A6;
  parameter P7 = A7;
  parameter P8 = A8;
  localparam L9 = A9;
  parameter Q1 = p::A1;
  assign o = P1 + P3 + P6;
  assign q = L9;
endmodule
