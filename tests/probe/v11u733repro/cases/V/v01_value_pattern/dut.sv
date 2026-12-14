module dut (output int q);
  typedef int t_t [2][4];
  function automatic t_t f();
    t_t a;
    for (int m = 0; m < 2; m++)
      for (int i = 0; i < 4; i++) a[m][i] = m * 4 + i + 1;
    return a;
  endfunction
  localparam t_t P = '{'{1, 2, 3, 4}, '{5, 6, 7, 8}};
  assign q = P[1][1];
endmodule
