// a program reads the $unit variable (Surelog imports into modules and interfaces only)
string label = "P";
program prg;
  initial $display("%s", label);
endprogram
module top;
  prg p();
endmodule
