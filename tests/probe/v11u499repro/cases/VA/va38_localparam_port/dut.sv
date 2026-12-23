module sub #(parameter P = 1, localparam L = P + 1) (output logic [15:0] o);
  assign o = L;
endmodule
module top (output logic [15:0] o);
  sub #(.P(8'h12)) u(o);
endmodule
