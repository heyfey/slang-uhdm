module dut (output logic [3:0] q);
  typedef int unsigned t_t [4];
  function automatic t_t f(input int unsigned s);
    localparam int unsigned K = 3;
    t_t a;
    for (int unsigned i = 0; i < 4; i++) a[i] = (i * K + s) % 4;
    return a;
  endfunction
  localparam t_t P = f(1);
  assign q = P[2];
endmodule
