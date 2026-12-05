module dut (output logic [15:0] o);
  localparam bit [1:0][15:0] P = '{16'd1, 16'd2};
  assign o = P[1];
endmodule
