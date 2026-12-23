module dut(input logic [3:0] arr [4], output logic [3:0] x [3]);
  for (genvar g = 0; g < 3; g++) begin : gg
    always_comb x[g] = arr.xor() with (item.index[0] ? item : 4'h0);
  end
endmodule
