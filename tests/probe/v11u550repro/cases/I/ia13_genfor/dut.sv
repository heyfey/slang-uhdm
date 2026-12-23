// v11u550 I/ia13_genfor
module dut(input logic clk, input logic [7:0] s, output logic [3:0] m [2]);
  for (genvar g = 0; g < 2; g++) begin : gl
    always_ff @(posedge clk) m[g][s[g*2 +: 2]] <= 1'b1;
  end
endmodule
