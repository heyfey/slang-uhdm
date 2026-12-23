module sub #(parameter real G = 123456.7891234) (output longint o);
  localparam longint K = longint'(G * 1.0);
  assign o = K;
endmodule
module dut(output longint a);
  sub u1(a);
endmodule
