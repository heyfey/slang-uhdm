// pass 789 grid G: the compound body of grid V onto a variable declared in a generate-for
module m(output logic [31:0] o [2]);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    logic [31:0] w;
    assign w = f(6);
    assign o[i] = w;
  end
endmodule
