module top #(parameter int W = 5) (input logic [f(W)-1:0] a, output logic z);
  function automatic int f(int x); return x + 1; endfunction
  always_comb begin z = 0; foreach (a[k]) z ^= a[k]; end
endmodule
