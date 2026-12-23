module sub #(parameter real G = 3.25) (output longint o);
  localparam real L = G * 2.0;
  localparam int K = int'(L * 1.5);
  assign o = K;
endmodule
module dut(output longint a, b);
  sub u0(a);
  sub #(.G(3.4)) u1(b);
endmodule
