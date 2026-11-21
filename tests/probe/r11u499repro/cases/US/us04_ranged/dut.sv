module sub #(parameter [7:0] P = 1) (output logic [15:0] o);
  assign o = P;
endmodule
module top (output logic [15:0] o);
  sub #(.P(4'h3)) u(o);
endmodule
