module leaf #(parameter int unsigned IX = 3) (input logic [15:0] d, output logic [15:0] q);
  for (genvar b = 0; b < 2; b++)
    assign q[IX+b] = d[b];
endmodule
module dut (input logic [15:0] d, output logic [15:0] q);
  leaf u (.d(d), .q(q));
endmodule
