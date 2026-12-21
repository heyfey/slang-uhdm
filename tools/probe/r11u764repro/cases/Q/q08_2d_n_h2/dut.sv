package pk;
  typedef logic [3:0][7:0] t_t;
  parameter t_t D = 32'hac533bf4;
endpackage
module c import pk::*; #(
  parameter t_t P = D
) (output logic o);
  assign o = 1'b0;
endmodule
module m import pk::*; #(
  parameter t_t R = D
) (output logic o);
  c #(.P(R)) u(.o(o));
endmodule
module top import pk::*; #(
  parameter t_t Q = D
) (output logic o);
  m #(.R(Q)) um(.o(o));
endmodule
