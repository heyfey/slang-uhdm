package pk;
  parameter int W = 8;
endpackage
module dut (input logic [31:0] a, output logic [7:0] y);
  for (genvar i = 0; i < 1; i++) begin : g
    always_comb y = a[i*pk::W +: pk::W];
  end
endmodule
