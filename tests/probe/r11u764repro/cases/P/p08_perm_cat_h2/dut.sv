package pk;
  parameter int W = 32;
  typedef logic [W-1:0][$clog2(W)-1:0] perm_t;
  parameter perm_t D = {
    160'h1e35ecba467fd1b12e958152c04fa43878a8daed
  };
endpackage
module c import pk::*; #(
  parameter perm_t P = D
) (output logic o);
  assign o = 1'b0;
endmodule
module m import pk::*; #(
  parameter perm_t R = D
) (output logic o);
  c #(.P(R)) u(.o(o));
endmodule
module top import pk::*; #(
  parameter perm_t Q = D
) (output logic o);
  m #(.R(Q)) um(.o(o));
endmodule
