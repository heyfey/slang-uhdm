parameter int unsigned ZB = 6;
module sub (output logic [31:ZB] y);
  assign y = '0;
endmodule
module dut (output logic [31:6] y1, y2);
  sub u1 (.y(y1));
  sub u2 (.y(y2));
endmodule
