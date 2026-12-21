package pk;
  parameter int W = 32;
  typedef logic [W-1:0] s_t;
  parameter s_t D = 32'hac533bf4;
endpackage
module c import pk::*; #(
  parameter s_t P = D
) (output logic o);
  assign o = 1'b0;
endmodule
module m import pk::*; #(
  parameter s_t R = D
) (output logic o);
  c #(.P(R)) u(.o(o));
endmodule
module top import pk::*; #(
  parameter s_t Q = D
) (output logic o);
  m #(.R(Q)) um(.o(o));
endmodule
