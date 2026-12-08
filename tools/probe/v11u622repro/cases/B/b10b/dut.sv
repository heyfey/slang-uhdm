module leaf (input logic [15:0] d, output logic [15:0] q);
  for (genvar b = 0; b < 1; b++) begin : g
    localparam int K = 3;
    assign q[K] = d[b];
  end
endmodule
module dut (input logic [15:0] d, output logic [15:0] q);
  leaf u (.d(d), .q(q));
endmodule
