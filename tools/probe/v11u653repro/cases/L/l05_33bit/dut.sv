module top(output logic [32:0] o);
  enum logic [32:0] {W0 = 33'h1_0000_0000, W1} wv;
  assign wv = W0;
  assign o = wv;
endmodule
