package pk;
  typedef logic signed [95:0] t_t;
  parameter t_t D = {32'h1, 32'h2, 32'h3};
endpackage
module leaf import pk::*; #(
  parameter t_t P = D
) (output logic o);
  assign o = ^P;
endmodule
module wrap import pk::*; #(
  parameter t_t P = D
) (output logic o);
  leaf #(.P(P)) u_leaf (.o(o));
endmodule
module top(output logic o);
  wrap u0 (.o(o));
endmodule
