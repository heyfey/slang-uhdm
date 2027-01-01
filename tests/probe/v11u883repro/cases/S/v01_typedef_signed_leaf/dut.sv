module t(input logic [7:0] a, output logic [7:0] y);
  typedef logic signed [7:0] s_t;
  s_t m [4];
  assign y = m[0];
endmodule
