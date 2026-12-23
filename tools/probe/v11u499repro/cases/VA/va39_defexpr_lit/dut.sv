module sub #(parameter P = 4'h1 << 2) (output logic [15:0] o);
  assign o = P;
endmodule
module top (output logic [15:0] o);
  sub #(.P(3'b101)) u(o);
endmodule
