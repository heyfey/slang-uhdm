module leaf (input logic [7:0] x, output logic [2:0] z);
  for (genvar g = 0; g < 3; g++) begin : gl
    localparam int L = 3;
    always_comb z[g] = x[L];
  end
endmodule
module dut (input logic [7:0] x, output logic [2:0] z [2]);
  for (genvar k = 0; k < 2; k++) begin : gk
    leaf u (.x(x), .z(z[k]));
  end
endmodule
