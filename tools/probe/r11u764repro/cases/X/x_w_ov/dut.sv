package pk;
  parameter int W = 32;
  typedef logic [159:0] t_t;
  parameter t_t D = 160'h1e35ecba467fd1b12e958152c04fa43878a8daed;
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
