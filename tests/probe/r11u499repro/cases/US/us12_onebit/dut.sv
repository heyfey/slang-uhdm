module sub #(parameter P = 0) (output logic [15:0] o);
  assign o = P;
endmodule
module top (output logic [15:0] o);
  sub #(.P(1'b1)) u(o);
endmodule
