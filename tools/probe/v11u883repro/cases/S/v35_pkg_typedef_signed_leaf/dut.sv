package p;
  typedef logic signed [7:0] s_t;
endpackage
module t(input logic [7:0] a, output logic [7:0] y);
  p::s_t m [4];
  assign y = m[0];
endmodule
