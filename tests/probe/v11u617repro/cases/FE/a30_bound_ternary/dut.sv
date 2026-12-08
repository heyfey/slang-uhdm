module top #(parameter int W = 5) (input logic [(W>4 ? W : 4)-1:0] a, output logic z);
  always_comb begin z = 0; foreach (a[k]) z ^= a[k]; end
endmodule
