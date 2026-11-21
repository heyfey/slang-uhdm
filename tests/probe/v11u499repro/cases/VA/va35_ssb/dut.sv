module sub #(parameter P = 1) (output logic [127:0] o);
  localparam Q = P;
  assign o = Q;
endmodule
module top (output logic [127:0] o);
  sub #(.P(4'sb1010)) u(o);
endmodule
