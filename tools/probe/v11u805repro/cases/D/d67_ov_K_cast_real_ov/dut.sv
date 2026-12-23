module sub #(parameter real G = 3.25, parameter int K = int'(G * 4.0)) (output longint o);
  assign o = K;
endmodule
module dut(output longint a, b, c);
  localparam real X = 1.75;
  sub u0(a);
  sub #(.G(2.0), .K(int'(X * 2.0))) u1(b);
  sub #(.G(2.0)) u2(c);
endmodule
