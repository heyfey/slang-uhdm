module sub #(parameter real G = -1.0e-9) (output longint o);
  localparam longint K = longint'(G * 1.0);
  assign o = K;
endmodule
module dut(output longint a);
  sub u1(a);
endmodule
