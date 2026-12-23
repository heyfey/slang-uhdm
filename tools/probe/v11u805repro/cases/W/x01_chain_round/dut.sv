module sub #(parameter real G = 0.1234567) (output longint o);
  localparam real L = G * 4.0;
  localparam longint K = longint'(L * 1.0);
  assign o = K;
endmodule
module dut(output longint a);
  sub u1(a);
endmodule
