// verifier 789, y02 split: a package-parameter actual onto an element select of a port in a generate-if, alone
package pk;
  parameter int PP = 3;
endpackage
module m #(parameter int N = 3) (output logic [31:0] o [4], output logic [7:0] q);
  function automatic int f(int a);
    return a + 1;
  endfunction
  if (N > 2) begin : h
    assign o[2] = f(pk::PP);
  end
endmodule
