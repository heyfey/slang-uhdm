module dut #(parameter type T = logic [3:0]) (input T [3:0] d, output logic y);
  always_comb begin : blk
    y = 1'b0;
    begin : inner
      foreach (d[i]) y = y ^ d[i][0];
    end
  end
endmodule
