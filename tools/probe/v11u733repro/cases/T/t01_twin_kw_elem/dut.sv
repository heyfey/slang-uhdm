module dut (output logic [7:0] q);
  typedef logic [7:0] b_t;
  typedef logic [7:0] t_t [2][3];
  function automatic t_t f(input int unsigned s);
    t_t a;
    for (int unsigned m = 0; m < 2; m++)
      for (int unsigned i = 0; i < 3; i++) a[m][i] = 8'(i + s);
    return a;
  endfunction
  localparam t_t P = f(1);
  assign q = P[1][2];
endmodule
