module dut (output logic [3:0] q);
  typedef int unsigned t_t [1][4];
  function automatic t_t f(input int unsigned s);
    t_t a;
    for (int unsigned i = 0; i < 4; i++) a[0][i] = (i * 3 + s) % 4;
    return a;
  endfunction
  localparam t_t P = f(1);
  if (1) begin : g
    assign q = P[0][2];
  end
endmodule
