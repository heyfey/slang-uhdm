module dut #(parameter int unsigned BW = 8) (input logic [15:0] d, output logic [15:0] q);
  for (genvar b = 0; b < 1; b++) begin : g
    assign q[BW-1:0] = d[7:0];
  end
endmodule
