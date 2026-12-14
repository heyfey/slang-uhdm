module dut (output logic [3:0] q [4]);
  typedef int unsigned t_t [4][1];
  function automatic t_t f(input int unsigned s);
    t_t a;
    for (int unsigned i = 0; i < 4; i++) a[i][0] = (i * 3 + s) % 4;
    return a;
  endfunction
  localparam t_t P = f(1);
  for (genvar i = 0; i < 4; i++) begin : g
    assign q[i] = P[i][0];
  end
endmodule
