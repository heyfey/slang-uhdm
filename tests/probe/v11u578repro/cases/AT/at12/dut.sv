module dut (input logic [31:0] a, output logic [7:0] y);
  for (genvar i = 0; i < 1; i++) begin : g
    localparam int L = 8;
    always_comb y = a[i*L +: L];
  end
endmodule
