module c #(parameter W = 2, parameter V = 3) (output [31:0] o);
  localparam S = W;
  localparam T = W + V;
  localparam [7:0] U = W;
  parameter R = S * 2;
  assign o = S + T + U + R;
endmodule
module m #(parameter X = 9) (output [31:0] a, b, c0, d);
  c u0(a);
  c u1(b);
  c #(.W(7)) u2(c0);
  c #(.V(1)) u3(d);
  defparam u1.W = 4;
  defparam u2.W = 5;
  defparam u3.W = X;
endmodule
module y02(output [31:0] a, b, c0, d, e);
  m t0(a, b, c0, d);
  c t1(e);
  defparam t1.V = 8'd11;
endmodule
