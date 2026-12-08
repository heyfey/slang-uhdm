module leaf #(parameter int unsigned BW = 8) (input logic [15:0] d, output logic [15:0] q);
  for (genvar b = 0; b < 2; b++) begin : g
    assign q[b*BW +: BW] = d[b*BW +: BW];
  end
endmodule
module dut (input logic [15:0] d, output logic [15:0] q);
  leaf #(.BW(8)) u (.d(d), .q(q));
endmodule
