module dut (output logic [7:0] o);
  localparam logic [3:0][7:0] P = '{0: 8'h11, 1: 8'h22, 2: 8'h33, 3: 8'h44};
  assign o = P[1];
endmodule
