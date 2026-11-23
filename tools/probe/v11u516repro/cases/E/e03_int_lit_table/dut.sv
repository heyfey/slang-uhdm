module dut(output logic [7:0] y);
  localparam logic [3:0][7:0] T = 32'h01020304;
  assign y = T[0];
endmodule
