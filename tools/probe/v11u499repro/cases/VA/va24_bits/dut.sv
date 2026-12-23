module sub #(parameter P = 1) (output logic [15:0] o);
  assign o = $bits(P);
endmodule
module top (output logic [15:0] o);
  sub #(.P(12'h7)) u(o);
endmodule
