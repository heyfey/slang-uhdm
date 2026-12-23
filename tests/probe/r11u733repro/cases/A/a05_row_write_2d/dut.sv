module dut (output logic [3:0] q [4]);
  typedef int unsigned r_t [4];
  typedef int unsigned t_t [1][4];
  function automatic t_t f(input int unsigned s);
    t_t a;
    r_t r;
    for (int unsigned i = 0; i < 4; i++) r[i] = (i * 3 + s) % 4;
    a[0] = r;
    return a;
  endfunction
  localparam t_t P = f(1);
  for (genvar i = 0; i < 4; i++) begin : g
    assign q[i] = P[0][i];
  end
endmodule
