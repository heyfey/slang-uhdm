module sub #(parameter P = 1) (output logic [15:0] o);
  assign o = P;
endmodule
module top (output logic [15:0] o);
  sub #(.P(5'b10110)) u(o);
endmodule
