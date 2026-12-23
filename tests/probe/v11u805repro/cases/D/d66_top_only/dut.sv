module dut #(parameter real G = 3.4) (output longint o);
  localparam int K = int'(G * 4.0);
  assign o = K;
endmodule
