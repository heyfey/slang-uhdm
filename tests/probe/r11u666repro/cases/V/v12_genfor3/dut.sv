module dut(input logic [7:0] a, output logic [7:0] z [3]);
  for (genvar k = 0; k < 3; k++) begin : g
    always_comb begin
      var signed [7:0] x;
      x = a + 'h1;
      z[k] = x;
    end
  end
endmodule
