package pf;
  function automatic int lg(input int n);
    return $clog2(n);
  endfunction
  function automatic int lg1(input int n);
    return $clog2(n) + 1;
  endfunction
  function automatic int sub16(input int n);
    return n - 16;
  endfunction
  function automatic int bitsof(input int n);
    return $bits(n);
  endfunction
  function automatic int pick(input int n);
    return (n > 4) ? $clog2(n) : 1;
  endfunction
  function automatic int via(input int n);
    return lg(n);
  endfunction
  parameter int A = lg(8);
  parameter int unsigned B = lg(8);
  parameter logic [7:0] C = lg(8);
  parameter D = lg(8);
  parameter int E = lg1(8);
  parameter int F = sub16(8);
  parameter int G = bitsof(8);
  parameter int H = pick(64);
  parameter int I = via(8);
  parameter integer J = lg(1024);
  localparam int K = lg(8);
endpackage
module top import pf::*; #(parameter int MA = lg(16), parameter MB = lg(16))
  (input logic [A:0] a, input logic [E:0] e, input logic [H:0] h,
   output logic [MA:0] ma, output logic [31:0] s);
  assign ma = a + e + h;
  assign s = A + B + C + D + F + G + I + J + K + MB;
endmodule
