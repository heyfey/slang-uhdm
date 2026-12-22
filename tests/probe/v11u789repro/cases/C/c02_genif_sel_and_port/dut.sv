// verifier 789, y02 split: c01 beside a second fold of the same function onto the module's own port (bound)
package pk;
  parameter int PP = 3;
endpackage
module m #(parameter int N = 3) (output logic [31:0] o [4], output logic [7:0] q);
  function automatic int f(int a);
    return a + 1;
  endfunction
  if (N > 2) begin : h
    assign o[2] = f(pk::PP);
    assign q = f(4);
  end
endmodule
