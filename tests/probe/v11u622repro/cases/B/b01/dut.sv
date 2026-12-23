module leaf #(parameter int unsigned BW = 8) (input logic [15:0] d, output logic [15:0] q);
  for (genvar b = 0; b < 2; b++) begin : g
    assign q[b*8 +: BW] = d[b*8 +: 8];
  end
endmodule
module dut (input logic [15:0] d, output logic [15:0] q0, output logic [15:0] q1);
  leaf #(.BW(4)) u0 (.d(d), .q(q0));
  leaf #(.BW(8)) u1 (.d(d), .q(q1));
endmodule
