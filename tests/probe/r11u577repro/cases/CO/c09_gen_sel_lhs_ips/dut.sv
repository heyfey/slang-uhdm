// A select target, a sized cast of an indexed part select.
module dut(input logic [15:0] x, output logic [3:0] y [2]);
  for (genvar s = 0; s < 2; s++) begin : g
    assign y[s] = 4'(x[s*4 +: 4]);
  end
endmodule
