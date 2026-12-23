module sub #(parameter real G = 1.0) (output longint o);
  localparam longint K = longint'(G * 1.0);
  assign o = K;
endmodule
module dut(output longint a);
  sub #(.G(123456.789)) u1(a);
endmodule
