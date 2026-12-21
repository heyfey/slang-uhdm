package pk;
  typedef logic [3:0][39:0] t_t;
  parameter t_t D = {40'h1, 40'h2, 40'h3, 40'h4};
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
module m2 import pk::*; #(
  parameter t_t R2 = D
) (output logic o);
  m1 #(.R1(R2)) u(.o(o));
endmodule
module top import pk::*; #(
  parameter t_t Q = D
) (output logic o);
  m2 #(.R2(Q)) u(.o(o));
endmodule
