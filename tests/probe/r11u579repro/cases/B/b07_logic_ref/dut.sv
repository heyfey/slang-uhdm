module dut (output logic [15:0] o);
  localparam logic [31:0] Q = 32'h00050006;
  localparam logic [1:0][15:0] P = Q;
  assign o = P[1];
endmodule
