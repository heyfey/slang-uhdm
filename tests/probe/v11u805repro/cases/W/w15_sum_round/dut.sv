module sub #(parameter real G = 0.0000004) (output longint o);
  localparam longint K = longint'(G + G);
  assign o = K;
endmodule
module dut(output longint a);
  sub u1(a);
endmodule
