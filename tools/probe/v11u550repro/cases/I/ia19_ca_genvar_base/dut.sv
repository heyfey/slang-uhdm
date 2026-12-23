// v11u550 I/ia19_ca_genvar_base
module dut(input logic [7:0] a, output logic [7:0] w);
  localparam logic [7:0] P = 8'hE4;
  for (genvar g = 0; g < 4; g++) begin : gl
    assign w[P[g*2 +: 2]*2 +: 2] = a[g*2 +: 2];
  end
endmodule
