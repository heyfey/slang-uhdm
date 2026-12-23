module top (output logic [69:0] o);
  localparam [99:0] W = 100'h9_8765_4321_0fed_cba9_8765_4321;
  assign o = W[10 +: 70];
endmodule
