module sub #(parameter real G = 2.5) (output longint o);
  localparam longint K = longint'(G * (3 / 2));
  assign o = K;
endmodule
module dut(output longint a);
  sub u1(a);
endmodule
