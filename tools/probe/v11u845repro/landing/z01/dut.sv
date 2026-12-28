package p845;
  localparam int A = 3;
  localparam int B = A * 2 + 1;
  localparam logic [7:0] C = 8'hA5 ^ 8'h0F;
  localparam integer D = (A > 2) ? A - 3 : A + 3;
  function automatic int f(input int x); return x + 1; endfunction
  localparam int E = f(A);
  localparam int F = f(f(B));
endpackage
module y01 #(parameter int W = p845::B, parameter logic [3:0] M = 4'b1010 & 4'b0110,
             parameter integer Z = (W > 4) ? W - 7 : 0)
            (input logic [W-1:0] a, output logic [W-1:0] y);
  localparam int L = W + p845::E;
  localparam bit [L-1:0] K = '1;
  assign y = a ^ W'(p845::F);
endmodule
module top845a(input logic [8:0] a, output logic [8:0] y, output logic [4:0] y2);
  y01 #(.W(9)) u0(.a(a), .y(y));
  y01 #(.W(5), .M(4'd3 + 4'd1)) u1(.a(a[4:0]), .y(y2));
endmodule
