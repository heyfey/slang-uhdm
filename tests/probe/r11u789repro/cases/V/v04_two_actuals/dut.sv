// pass 789 grid V: two actuals, the genvar and a literal
module m(output logic [31:0] o [3]);
  function automatic int f(bit [63:0] a, bit [63:0] b);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); nn += ((b[0] != 0) ? 2 : 0); return nn;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = f(i, 1);
  end
endmodule
