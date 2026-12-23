module sub #(parameter P = 1) (output logic [15:0] o);
  localparam L = 4'h3;
  assign o = P + L;
endmodule
module top (output logic [15:0] o);
  sub #(.P(5'h4)) u(o);
endmodule
