package pk;
  typedef int unsigned t_t [1][4];
endpackage
module dut (output logic [3:0] q [4]);
  function automatic pk::t_t f(input int unsigned s);
    pk::t_t a;
    for (int unsigned i = 0; i < 4; i++) a[0][i] = (i * 3 + s) % 4;
    return a;
  endfunction
  localparam pk::t_t P = f(1);
  for (genvar i = 0; i < 4; i++) begin : g
    assign q[i] = P[0][i];
  end
endmodule
