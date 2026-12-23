module sub #(parameter real G = 2.0) (output longint o);
  localparam real P = 0.1234567;
  localparam longint K = longint'(0.1234567 * 4.0);
  assign o = K;
endmodule
module dut(output longint a);
  sub u1(a);
endmodule
