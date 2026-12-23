module sub #(parameter real G = 3.25, parameter real O = -0.5, parameter int N = 3) (output longint o);
  localparam int K = int'($itor(N) * 1.5);
  assign o = K;
endmodule
module dut(output longint a, b);
  sub u0(a);
  sub #(.G(3.4)) u1(b);
endmodule
