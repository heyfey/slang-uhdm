module dut (output logic [7:0] o);
  localparam logic [1:0][3:0][7:0] R3 = '1;
  assign o = R3[1][0];
endmodule
