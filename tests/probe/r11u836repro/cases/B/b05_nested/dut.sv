`define IN(X, Y) arg_sink u_d (.po(X), .pi(Y))
`define OUT(X, Y) `IN(X, Y)
module top(output logic po, input logic pi);
  `OUT(po, pi);
endmodule
module arg_sink(output logic po, input logic pi);
  assign po = pi;
endmodule
