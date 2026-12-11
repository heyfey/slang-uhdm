parameter int unsigned ZB = 6;
module sub (output logic [31:ZB] y);
  assign y = '0;
endmodule
module dut (output logic [31:6] y [2]);
  sub u [1:0] (.y(y));
endmodule
