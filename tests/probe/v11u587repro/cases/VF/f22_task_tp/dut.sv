module dut #(parameter type T = logic [3:0]) (input T [3:0] d, output logic y);
  task automatic t();
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  endtask
  always_comb t();
endmodule
