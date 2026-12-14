module dut #(parameter int unsigned N = 1, parameter int unsigned W = 3) (output logic [3:0] q [3]);
  typedef int unsigned t_t [N][W];
  function automatic t_t f(input int unsigned s);
    t_t a;
    for (int unsigned i = 0; i < W; i++) a[0][i] = (i * 3 + s) % W;
    return a;
  endfunction
  localparam t_t P = f(1);
  for (genvar i = 0; i < 3; i++) begin : g
    assign q[i] = P[0][i];
  end
endmodule
