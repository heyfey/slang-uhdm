module dut (output logic [1:0] q);
  typedef enum logic [1:0] {A0, A1, A2} t_t [2][3];
  function automatic t_t f(input int unsigned s);
    t_t a;
    for (int unsigned m = 0; m < 2; m++)
      for (int unsigned i = 0; i < 3; i++) a[m][i] = A1;
    return a;
  endfunction
  localparam t_t P = f(1);
  assign q = P[1][2];
endmodule
