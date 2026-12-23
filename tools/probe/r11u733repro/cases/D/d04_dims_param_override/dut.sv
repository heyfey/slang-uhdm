module sub #(parameter int unsigned N = 1, parameter int unsigned W = 4) (output logic [3:0] q [W]);
  typedef int unsigned t_t [N][W];
  function automatic t_t f(input int unsigned s);
    t_t a;
    for (int unsigned i = 0; i < W; i++) a[0][i] = (i * 3 + s) % W;
    return a;
  endfunction
  localparam t_t P = f(1);
  for (genvar i = 0; i < W; i++) begin : g
    assign q[i] = P[0][i];
  end
endmodule
module dut (output logic [3:0] q [5]);
  sub #(.W(5)) u (.q(q));
endmodule
