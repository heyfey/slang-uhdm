module leaf #(parameter int unsigned IX = 3) (input logic [15:0] d, output logic [1:0][7:0] q);
  for (genvar b = 0; b < 2; b++) begin : g
    assign q[b][IX] = d[b];
  end
endmodule
module dut (input logic [15:0] d, output logic [1:0][7:0] q);
  leaf u (.d(d), .q(q));
endmodule
