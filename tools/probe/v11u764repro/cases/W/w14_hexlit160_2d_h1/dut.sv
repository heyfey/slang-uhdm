package pk;
  typedef logic [3:0][39:0] t_t;
  parameter t_t D = 160'haaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa;
endpackage
module c import pk::*; #(
  parameter t_t P = D
) (output logic o);
  assign o = ^P;
endmodule
module top import pk::*; #(
  parameter t_t Q = D
) (output logic o);
  c #(.P(Q)) u(.o(o));
endmodule
