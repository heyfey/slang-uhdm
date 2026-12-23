module sub #(parameter real G = 3.25) (output longint o);
  localparam int K = int'(G * 4.0);
  assign o = K;
endmodule
module dut(output longint a, b);
  sub u0(a);
  sub u1(b);
  defparam u1.G = 3.4;
endmodule
