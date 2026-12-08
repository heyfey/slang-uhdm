module leaf #(parameter int unsigned BW = 8) (input logic [15:0] d, output logic [15:0] q);
  assign q[0 +: BW] = d[0 +: BW];
  assign q[15:8] = d[15:8];
endmodule
module dut (input logic [15:0] d, output logic [15:0] q);
  leaf #(.BW(8)) u (.d(d), .q(q));
endmodule
