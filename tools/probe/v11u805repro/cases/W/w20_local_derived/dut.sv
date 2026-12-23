module sub #(parameter real G = 2.0) (output longint o);
  localparam real L = G / 3.0;
  localparam longint K = longint'(L * 3.0);
  assign o = K;
endmodule
module dut(output longint a);
  sub u1(a);
endmodule
