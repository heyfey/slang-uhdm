module sub #(parameter P = 1) (output logic [15:0] o);
  assign o = P;
endmodule
module top #(parameter X = 8'h12) (output logic [15:0] o);
  sub #(.P(X)) u(o);
endmodule
