package pk;
  typedef int t_t [4];
endpackage
module dut (output int q);
  localparam pk::t_t P = '{1, 2, 3, 4};
  assign q = P[1];
endmodule
