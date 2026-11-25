module dut(output logic [7:0] y);
  string s;
  initial s = const'("abc");
  assign y = 8'd1;
endmodule
