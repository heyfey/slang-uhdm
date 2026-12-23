module c #(parameter A = 8'd3, parameter W = 4, parameter P = 8'd1 << 2,
           parameter [7:0] T = 8'd1 << 2) (output [63:0] o);
  localparam B = A << 1;
  localparam C = A << W;
  localparam D = {4'd1, 4'd2} << 3;
  localparam E = (4'd1 << 2) << 3;
  localparam F = 8'sd3 <<< 2;
  localparam G = 16'(A) << 2;
  localparam H = (A + 8'd1) << 2;
  localparam I = 8'd0 << 4;
  localparam J = 60'd1 << 3;
  localparam K = 60'd1 << 4;
  localparam L = {2{4'd3}} << W;
  localparam M = B << 1;
  localparam N = 8'hff << 0;
  localparam Q = P << 1;
  localparam R = T << 1;
  assign o = B + C + D + E + F + G + H + I + J + K + L + M + N + Q + R;
endmodule
module y01(output [63:0] a, b, c0, d);
  c u0(a);
  c #(.A(8'd5)) u1(b);
  c #(.W(2), .P(4'd1 << 3)) u2(c0);
  c #(.A(5), .T(3)) u3(d);
endmodule
