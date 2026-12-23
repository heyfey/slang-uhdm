module dut (output logic [3:0] p [4], output logic [3:0] q [4]);
  typedef int unsigned t_t [1][4];
  function automatic t_t f(input int unsigned s);
    t_t a;
    for (int unsigned i = 0; i < 4; i++) a[0][i] = (i * 3 + s) % 4;
    return a;
  endfunction
  function automatic t_t g2(input int unsigned s);
    t_t a;
    for (int unsigned i = 0; i < 4; i++) a[0][i] = (i + s) % 4;
    return a;
  endfunction
  localparam t_t P = f(1);
  localparam t_t Q = g2(2);
  for (genvar i = 0; i < 4; i++) begin : g
    assign p[i] = P[0][i];
    assign q[i] = Q[0][i];
  end
endmodule
