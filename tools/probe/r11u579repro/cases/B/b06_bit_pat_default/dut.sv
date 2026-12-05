module dut (output logic [15:0] o);
  localparam bit [1:0][15:0] P = '{default: 16'd3};
  assign o = P[1];
endmodule
