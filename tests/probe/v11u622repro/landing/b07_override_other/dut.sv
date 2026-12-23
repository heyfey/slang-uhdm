module leaf #(parameter int unsigned BW = 8) (input logic [15:0] d, output logic [15:0] q);
  
  for (genvar b = 0; b < 2; b++) begin : g
    assign q[b*8 +: BW] = d[b*8 +: 4];
  end
endmodule
module dut (input logic [15:0] d, output logic [15:0] q, output logic [15:0] r);
  leaf #(.BW(4)) u (.d(d), .q(q));
endmodule
