package pk;
  typedef logic [3:0][39:0] t_t;
  parameter t_t A = {40'h1, 40'h2, 40'h3, 40'h4};
  parameter t_t B = {40'h5, 40'h6, 40'h7, 40'h8};
  parameter t_t D = 1'b1 ? A : B;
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
