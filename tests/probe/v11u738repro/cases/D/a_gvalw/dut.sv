module dut (input logic [7:0] x, output logic [2:0] z);
  for (genvar g = 0; g < 3; g++) begin : gl
    localparam int L = g;
    always_comb z[g] = x[L];
  end
endmodule
