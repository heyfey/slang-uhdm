module sub #(parameter P = 1) (output logic [127:0] o);
  localparam Q = P;
  assign o = Q;
endmodule
module top (output logic [127:0] o);
  sub #(.P(64'hDEAD_BEEF_0000_0001)) u(o);
endmodule
