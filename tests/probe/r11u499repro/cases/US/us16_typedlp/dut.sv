module sub #(parameter P = 1) (output logic [15:0] o);
  assign o = P;
endmodule
module top (output logic [15:0] o);
  localparam logic [7:0] M = 5;
  sub #(.P(M)) u(o);
endmodule
