module leaf #(parameter byte BW = 4) (input logic [15:0] d, output logic [15:0] q);
  for (genvar b = 0; b < 2; b++) begin : g
    assign q[b*4 +: BW] = d[b*4 +: 4];
  end
endmodule
module dut (input logic [15:0] d, output logic [15:0] q);
  leaf u (.d(d), .q(q));
endmodule
