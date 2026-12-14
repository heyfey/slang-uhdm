module dut (output logic [3:0] q [4]);
  typedef int unsigned t_t [1][4];
  function automatic t_t f(input int unsigned s);
    localparam int unsigned K = 3;
    t_t a;
    for (int unsigned i = 0; i < 4; i++) a[0][i] = (i * K + s) % 4;
    return a;
  endfunction
  localparam t_t P = f(1);
  for (genvar i = 0; i < 4; i++) begin : g
    assign q[i] = P[0][i];
  end
endmodule
