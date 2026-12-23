// pass 789 grid G: g01 with a compound assignment body
module m(output logic [31:0] o [2]);
  function automatic int f(int a);
    int nn; nn = a; nn += 1; return nn;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(i);
  end
endmodule
