// The cast's operand is a part select.
module dut(input logic [7:0] x, output logic [3:0] y [2]);
  for (genvar s = 0; s < 2; s++) begin : g
    assign y[s] = 4'(x[5:2]);
  end
endmodule
