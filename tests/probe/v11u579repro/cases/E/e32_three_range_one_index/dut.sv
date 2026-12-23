module dut (output logic [15:0] o);
  localparam logic [1:0][1:0][7:0] P = '{'{8'h11, 8'h22}, '{8'h33, 8'h44}};
  assign o = P[1];
endmodule
