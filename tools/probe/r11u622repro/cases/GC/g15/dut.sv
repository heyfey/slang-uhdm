module leaf #(parameter int unsigned BW = 8) (input logic [15:0] d, output logic [15:0] q);
  if (BW > 2) begin : g
    assign q[0 +: BW] = d[0 +: 8];
  end
endmodule
module dut (input logic [15:0] d, output logic [15:0] q);
  leaf u (.d(d), .q(q));
endmodule
