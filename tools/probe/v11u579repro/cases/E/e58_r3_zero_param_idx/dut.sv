module dut #(parameter int W = 2) (output logic [7:0] o);
  localparam logic [1:0][3:0][7:0] R3 = '0;
  assign o = R3[W-1][0];
endmodule
