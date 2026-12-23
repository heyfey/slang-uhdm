module dut (input logic [15:0] d, output logic [15:0] q);
  localparam int unsigned BW = 8;
  for (genvar b = 0; b < 2; b++) begin : g
    assign q[b*BW +: BW] = d[b*BW +: BW];
  end
endmodule
