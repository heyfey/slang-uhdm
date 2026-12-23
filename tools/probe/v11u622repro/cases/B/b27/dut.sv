module dut #(parameter int unsigned BW = 8) (input logic [15:0] d, output logic [15:0] q);
  for (genvar b = 0; b < 2; b++) begin : g
    for (genvar c = 0; c < 1; c++) begin : h
      assign q[BW+b] = d[b];
    end
  end
endmodule
