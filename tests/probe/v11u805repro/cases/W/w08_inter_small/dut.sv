module sub #(parameter real G = 1.0) (output longint o);
  localparam longint K = longint'(G * 1.0e-7 * 1.0e7);
  assign o = K;
endmodule
module dut(output longint a);
  sub u1(a);
endmodule
