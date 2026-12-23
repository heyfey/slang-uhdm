module leaf #(parameter real G = 3.25) (output longint o);
  localparam int K = int'(G * 4.0);
  assign o = K;
endmodule
module mid #(parameter real H = 1.0) (output longint o);
  leaf #(.G(H * 2.0)) l(o);
endmodule
module dut(output longint a, b);
  mid u0(a);
  mid #(.H(1.7)) u1(b);
endmodule
