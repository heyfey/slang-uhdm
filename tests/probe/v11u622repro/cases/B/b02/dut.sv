module leaf #(parameter int unsigned BW = 8) (input logic [15:0] d, output logic [15:0] q);
  for (genvar b = 0; b < 2; b++) begin : g
    assign q[BW+b] = d[b];
  end
endmodule
module dut (input logic [15:0] d, output logic [15:0] q);
  for (genvar k = 0; k < 1; k++) begin : pg
    leaf u (.d(d), .q(q));
  end
endmodule
