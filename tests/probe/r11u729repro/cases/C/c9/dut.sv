module dut (input logic [7:0] a, output logic [7:0] o);
  function automatic logic [7:0] f(logic [7:0] x);
    logic [7:0] r;
    r = x;
    for (int unsigned i = 0; i < 4; ++i)
      r[i] = 1'b1;
    for (int unsigned i = 0; i < 2; ++i)
      r[i+4] = 1'b1;
    return r;
  endfunction
  always_comb o = f(a);
endmodule
