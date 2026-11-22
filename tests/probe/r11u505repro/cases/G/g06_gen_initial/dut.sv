// § timeLitScaled505 § timeLitModuleUnit505 (r11u505: generate, task, program and class scopes)
`timescale 1ps/1fs
module top;
  time v;
  if (1) begin : g
    initial if ($time > 9ns) v = 11ns;
  end
endmodule
