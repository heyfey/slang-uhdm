module sub #(parameter real G = 3.25, parameter int K = int'(G * 4.0)) (output longint o);
  assign o = K;
endmodule
module dut(output longint a, b);
  sub u0(a);
  sub u1(b);
  defparam u1.K = 7;
endmodule
