module top #(parameter type T = bit [3:0]) (input T [1:0] d, output T [1:0] q);
  always_comb begin
    q = '0;
    foreach (d[i]) q[i] = d[i];
  end
endmodule
