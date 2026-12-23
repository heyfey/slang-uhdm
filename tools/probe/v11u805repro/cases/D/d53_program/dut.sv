program prg #(parameter real G = 3.25);
  localparam int K = int'(G * 4.0);
  int w;
  initial w = K;
endprogram
module dut();
  prg p0();
  prg #(.G(3.4)) p1();
endmodule
