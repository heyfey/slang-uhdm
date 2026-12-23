module dut #(parameter type T = logic [3:0]) (input logic a, output T [3:0] d);
  always_comb begin
    foreach (d[i]) d[i] = {$bits(T){a}};
  end
endmodule
