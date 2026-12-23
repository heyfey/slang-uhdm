// verifier 789 grid U (generate-scope valued actuals, selecting body): a package parameter in a generate-if
package pk;
  parameter int PP = 2;
endpackage
module m #(parameter bit P = 1) (output logic [31:0] o [2]);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  if (P) begin : g
    assign o[0] = f(pk::PP);
  end
endmodule
