module dut (output logic [15:0] o);
  localparam bit [1:0][15:0] P = 32'h00010002;
  assign o = P[0];
endmodule
