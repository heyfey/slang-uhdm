module dut(output logic [1:0] y);
  localparam logic [1:0][3:0][1:0] T = 16'hA5C3;
  assign y = T[1][2];
endmodule
