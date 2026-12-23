module dut #(parameter type T = logic [3:0]) (input T [3:0] d, output logic y);
  always_comb begin : blk
    logic [1:0] d;
    d = '0;
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i];
  end
endmodule
