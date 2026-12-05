// A namesake of the target in the module body (§ 198 declines: cloned).
module dut(input logic [15:0] x, output logic [3:0] y [2]);
  logic [3:0] t;
  assign t = x[3:0];
  for (genvar s = 0; s < 2; s++) begin : g
    logic [3:0] t;
    assign t = 4'(x[s*4 +: 4]);
    assign y[s] = t;
  end
endmodule
