module sub #(parameter real G = 3.25, parameter int K = int'(G * 4.0)) (output longint o);
  assign o = K;
endmodule
module dut(output longint a, b);
  localparam real X = 1.75;
  sub u0(a);
  sub #(.K(int'(X * 2.0))) u1(b);
endmodule
