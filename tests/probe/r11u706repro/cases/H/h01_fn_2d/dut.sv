module dut #(parameter int unsigned N = 1) (output logic [3:0] q);
  typedef int unsigned t_t [N][3];
  function automatic t_t mkf(input int unsigned s);
    t_t a;
    for (int unsigned i = 0; i < 3; i++) a[0][i] = i + s;
    return a;
  endfunction
  localparam t_t P = mkf(1);
  assign q = P[0][1];
endmodule
