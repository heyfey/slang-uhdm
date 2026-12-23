// pass 789 grid V: a function whose body selects its formal, called with a literal actual `6` in a generate-for
module m(output logic [31:0] o [3]);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = f(6);
  end
endmodule
