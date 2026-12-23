module dut (output int q);
  typedef int t_t [4];
  localparam t_t P = '{1, 2, 3, 4};
  function automatic int g(input int k);
    return P[k];
  endfunction
  assign q = g(1);
endmodule
