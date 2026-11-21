module sub #(parameter P = 1) (output logic [127:0] o);
  localparam Q = P;
  assign o = Q;
endmodule
module top (output logic [127:0] o);
  sub #(.P(16'hAB_CD)) u(o);
endmodule
