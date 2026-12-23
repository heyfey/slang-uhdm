// § timeLitScaled505 § timeLitModuleUnit505 (r11u505: generate, task, program and class scopes)
`timescale 1ps/1fs
module top;
  time v;
  logic clk;
  initial if ($time > 9ns) v = 11ns;
  always @(posedge clk) v <= 15ns;
  task automatic t();
    v = 17ns;
  endtask
endmodule
