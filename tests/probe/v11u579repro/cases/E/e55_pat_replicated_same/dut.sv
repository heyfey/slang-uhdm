module dut (output logic [7:0] o);
  localparam logic [3:0][7:0] P = '{8'hA5, 8'hA5, 8'hA5, 8'hA5};
  assign o = P[3];
endmodule
