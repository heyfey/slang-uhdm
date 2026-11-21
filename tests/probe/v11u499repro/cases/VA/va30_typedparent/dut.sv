module sub #(parameter P = 1) (output logic [15:0] o);
  localparam Q = P;
  assign o = Q;
endmodule
module top #(parameter logic [7:0] X = 8'h12) (output logic [15:0] o);
  sub #(.P(X)) u(o);
endmodule
