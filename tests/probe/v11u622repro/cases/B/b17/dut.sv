module leaf (input logic [15:0] d, output logic [15:0] q);
  parameter int unsigned IX = 3;
  for (genvar b = 0; b < 2; b++) begin : g
    assign q[IX+b] = d[b];
  end
endmodule
module dut (input logic [15:0] d, output logic [15:0] q);
  leaf u (.d(d), .q(q));
endmodule
