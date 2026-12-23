// § timeLitScaled505 § timeLitModuleUnit505 (r11u505: generate, task, program and class scopes)
program prg;
  timeunit 1ps;
  timeprecision 1ps;
  parameter P = 5ns;
  initial #5ns $display(P);
endprogram
module top;
  timeunit 1ns;
  timeprecision 1ns;
endmodule
