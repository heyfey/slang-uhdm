module dut (output logic [7:0] o);
  localparam logic [3:0][7:0] P = '1;
  assign o = P[2];
endmodule
