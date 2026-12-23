module sub #(parameter real G = 3.25, parameter int K = int'(G * 4.0)) (output longint o);
  assign o = K;
endmodule
module dut(output longint a, b);
  sub u0(a);
  sub #(.G(3.4)) u1(b);
endmodule
