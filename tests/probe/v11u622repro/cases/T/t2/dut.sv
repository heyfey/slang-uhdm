module dut #(parameter logic [3:0] BW = 4'h8) (input logic [15:0] d, output logic [15:0] q);
  for (genvar b = 0; b < 2; b++) begin : g
    assign q[BW+b] = d[b];
  end
endmodule
