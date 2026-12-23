module leaf  (input logic [15:0] d, output logic [15:0] q);
  localparam int unsigned BW = 8;
  for (genvar b = 0; b < 2; b++) begin : g
    assign q[b*8 +: BW] = d[b*8 +: 8];
  end
endmodule
module dut (input logic [15:0] d, output logic [15:0] q, output logic [15:0] r);
  leaf u (.d(d), .q(q));
endmodule
