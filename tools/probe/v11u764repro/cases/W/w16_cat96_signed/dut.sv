package pk;
  typedef logic signed [95:0] t_t;
  parameter t_t D = {32'h1, 32'h2, 32'h3};
endpackage
module c import pk::*; #(
  parameter t_t P = D
) (output logic o);
  assign o = ^P;
endmodule
module m1 import pk::*; #(
  parameter t_t R1 = D
) (output logic o);
  c #(.P(R1)) u(.o(o));
endmodule
module top import pk::*; #(
  parameter t_t Q = D
) (output logic o);
  m1 #(.R1(Q)) u(.o(o));
endmodule
