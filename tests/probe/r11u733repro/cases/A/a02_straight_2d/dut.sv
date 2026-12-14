module dut (output logic [3:0] q [4]);
  typedef int unsigned t_t [1][4];
  function automatic t_t f(input int unsigned s);
    t_t a;
    a[0][0] = s; a[0][1] = s + 1; a[0][2] = s + 2; a[0][3] = s + 3;
    return a;
  endfunction
  localparam t_t P = f(1);
  for (genvar i = 0; i < 4; i++) begin : g
    assign q[i] = P[0][i];
  end
endmodule
