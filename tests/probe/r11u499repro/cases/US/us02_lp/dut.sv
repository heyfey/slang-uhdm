module sub #(parameter P = 1) (output logic [15:0] o);
  assign o = P;
endmodule
module top (output logic [15:0] o);
  localparam M = 8'h12;
  sub #(.P(M)) u(o);
endmodule
