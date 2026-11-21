program prg #(parameter P = 1) (output logic [15:0] o);
  localparam Q = P;
  assign o = Q;
endprogram
module top (output logic [15:0] o);
  prg #(.P(7'h5)) p(o);
endmodule
