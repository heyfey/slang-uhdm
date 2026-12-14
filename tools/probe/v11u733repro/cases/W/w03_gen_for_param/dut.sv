module dut (output int q [3]);
  typedef int t_t [4];
  for (genvar k = 0; k < 3; k++) begin : g
    localparam t_t P = '{k, 2, 3, 4};
    assign q[k] = P[0];
  end
endmodule
