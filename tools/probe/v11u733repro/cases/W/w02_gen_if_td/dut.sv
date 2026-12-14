module dut (output int q);
  if (1) begin : gb
    typedef int t_t [4];
    localparam t_t P = '{1, 2, 3, 4};
    assign q = P[1];
  end
endmodule
