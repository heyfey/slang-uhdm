module t(input logic [7:0] a, output logic [7:0] y);
  typedef logic signed [7:0] a_t [4];
  a_t m;
  assign y = m[0];
endmodule
