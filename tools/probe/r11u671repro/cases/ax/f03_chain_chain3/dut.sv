parameter int unsigned ZB = 6;
module c3 (output logic [31:ZB] y);
  assign y = '0;
endmodule
module c2 (output logic [31:6] y);
  c3 u (.y(y));
endmodule
module dut (output logic [31:6] y);
  c2 u (.y(y));
endmodule
