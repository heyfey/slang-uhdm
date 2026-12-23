module dut (output int q [3]);
  typedef int t_t [1][3];
  localparam t_t P = '{'{5, 6, 7}};
  for (genvar i = 0; i < 3; i++) begin : g
    assign q[i] = P[0][i];
  end
endmodule
