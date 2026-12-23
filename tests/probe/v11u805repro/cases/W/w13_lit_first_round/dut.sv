module sub #(parameter real G = 4.0) (output longint o);
  localparam longint K = longint'(0.1234567 * G);
  assign o = K;
endmodule
module dut(output longint a);
  sub u1(a);
endmodule
