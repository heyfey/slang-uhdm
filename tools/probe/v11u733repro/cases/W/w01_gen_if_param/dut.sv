module dut (output int q);
  typedef int t_t [4];
  if (1) begin : gb
    localparam t_t P = '{1, 2, 3, 4};
    assign q = P[1];
  end
endmodule
