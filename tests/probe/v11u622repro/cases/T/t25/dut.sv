module dut (input logic [15:0] d, output logic [15:0] q);
  localparam logic [3:0] BW = 4'h8;
  for (genvar b = 0; b < 1; b++) begin : g
    assign q[BW] = d[b];
  end
endmodule
