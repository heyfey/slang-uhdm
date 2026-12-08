module leaf #(parameter int unsigned HI = 7, parameter int unsigned LO = 0) (input logic [15:0] d, output logic [15:0] q);
  for (genvar b = 0; b < 1; b++) begin : g
    assign q[HI:LO] = d[7:0];
  end
endmodule
module dut (input logic [15:0] d, output logic [15:0] q);
  leaf u (.d(d), .q(q));
endmodule
