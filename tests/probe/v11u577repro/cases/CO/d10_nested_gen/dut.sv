module dut(input logic [15:0] x, output logic [3:0] y [2][2]);
  for (genvar s = 0; s < 2; s++) begin : g
    for (genvar r = 0; r < 2; r++) begin : h
      assign y[s][r] = 4'(x[(s*2+r)*4 +: 4]);
    end
  end
endmodule
