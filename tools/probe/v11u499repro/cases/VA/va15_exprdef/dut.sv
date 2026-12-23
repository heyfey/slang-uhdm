module sub #(parameter P = 2 + 3) (output logic [15:0] o);
  localparam Q = P;
  assign o = Q;
endmodule
module top (output logic [15:0] o);
  sub #(.P(6'd7)) u(o);
endmodule
