module sub #(parameter real G = 3.25, parameter type T = int) (output longint o);
  localparam T K = int'(G * 4.0);
  assign o = K;
endmodule
module dut(output longint a, b);
  sub u0(a);
  sub #(.G(3.4), .T(shortint)) u1(b);
endmodule
