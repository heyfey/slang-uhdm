module dut (output logic [15:0] o);
  localparam logic [1:0][15:0] P = '{16'd1, 16'd2};
  always_comb o = P[0];
endmodule
