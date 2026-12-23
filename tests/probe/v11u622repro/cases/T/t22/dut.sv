module dut #(parameter int BW = 'h8) (input logic [15:0] d, output logic [15:0] q);
  for (genvar b = 0; b < 1; b++) begin : g
    assign q[BW] = d[b];
  end
endmodule
