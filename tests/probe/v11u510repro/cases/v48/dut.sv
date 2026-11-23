module top #(parameter type T = logic [3:0], parameter int W = 4) (input T [W-1:0] d, output T [W-1:0] q);
  always_comb begin
    q = '0;
    foreach (d[i]) q[i] = d[i];
  end
endmodule
