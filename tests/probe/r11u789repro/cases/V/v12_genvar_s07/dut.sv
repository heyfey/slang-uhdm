// pass 789 grid V: the genvar as the actual, two iterations whose run copies the same arm (786's s07)
module m(output logic [31:0] o [2]);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(i);
  end
endmodule
