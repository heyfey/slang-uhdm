module dut (output logic [3:0] q [3], output logic [3:0] r [3]);
  typedef int unsigned t_t [2][3];
  function automatic t_t f(input int unsigned s);
    t_t a;
    for (int unsigned j = 0; j < 2; j++)
      for (int unsigned i = 0; i < 3; i++) a[j][i] = (i + j + s) % 4;
    return a;
  endfunction
  localparam t_t P = f(1);
  for (genvar i = 0; i < 3; i++) begin : g
    assign q[i] = P[0][i];
    assign r[i] = P[1][i];
  end
endmodule
