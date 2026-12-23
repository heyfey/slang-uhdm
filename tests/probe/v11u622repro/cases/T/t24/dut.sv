module leaf #(parameter BW = 8) (input logic [15:0] d, output logic [15:0] q);
  for (genvar b = 0; b < 1; b++) begin : g
    assign q[BW] = d[b];
  end
endmodule
module dut (input logic [15:0] d, output logic [15:0] q);
  leaf #(.BW(9)) u (.d(d), .q(q));
endmodule
