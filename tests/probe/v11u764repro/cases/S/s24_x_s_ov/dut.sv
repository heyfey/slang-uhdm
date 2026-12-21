package pk;
  parameter int W = 32;
  typedef logic signed [W-1:0] t_t;
  parameter t_t D = 32'hac533bf4;
endpackage
module c import pk::*; #(
  parameter t_t R = D,
  parameter t_t P = R
) (output logic o);
  assign o = 1'b0;
endmodule
module top import pk::*; #(
  parameter t_t Q = D
) (output logic o);
  c #(.P(Q)) u(.o(o));
endmodule
