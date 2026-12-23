module dut (output logic [7:0] o);
  localparam logic [3:0][7:0] P = '{8'h44, 8'h33, 8'h22, 8'h11};
  assign o = P[1];
endmodule
