module dut (output logic [7:0] q [4]);
  typedef byte unsigned t_t [1][4];
  function automatic t_t f(input int unsigned s);
    t_t a;
    for (int unsigned i = 0; i < 4; i++) a[0][i] = 8'(i * 3 + s);
    return a;
  endfunction
  localparam t_t P = f(1);
  for (genvar i = 0; i < 4; i++) begin : g
    assign q[i] = P[0][i];
  end
endmodule
