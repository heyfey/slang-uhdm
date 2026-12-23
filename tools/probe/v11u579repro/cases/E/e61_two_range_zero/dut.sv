module dut (output logic [7:0] o);
  localparam logic [3:0][7:0] R = '0;
  assign o = R[1];
endmodule
