module dut (output logic [15:0] o);
  localparam logic [0:1][15:0] P = '{16'd1, 16'd2};
  assign o = P[0];
endmodule
