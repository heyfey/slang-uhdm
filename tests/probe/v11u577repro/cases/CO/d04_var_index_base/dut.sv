module dut(input logic [15:0] x, input logic [1:0] k, output logic [3:0] y [2]);
  for (genvar s = 0; s < 2; s++) begin : g
    assign y[s] = 4'(x[k*4 +: 4]);
  end
endmodule
