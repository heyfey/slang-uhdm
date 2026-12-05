// A generate-local target.
module dut(input logic [15:0] x, output logic [3:0] y [2]);
  for (genvar s = 0; s < 2; s++) begin : g
    logic [3:0] l;
    assign l = 4'(x[s*4 +: 4]);
    assign y[s] = l;
  end
endmodule
