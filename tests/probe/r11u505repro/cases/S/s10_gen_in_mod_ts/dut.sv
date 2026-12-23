// § timeLitScaled505 § timeLitModuleUnit505 (r11u505: which scope scales a time literal (module, interface, package, program, class, function, task, generate, macro, include))
`timescale 1ps/1fs
module top;
  if (1) begin : g
    logic a;
    initial begin
      if ($time > 1s) a = 1'b0;
      if ($time > 1ms) a = 1'b1;
      if ($time > 1us) a = 1'b0;
      if ($time > 1ns) a = 1'b1;
      if ($time > 1ps) a = 1'b0;
      if ($time > 1fs) a = 1'b1;
      if ($time > 7fs) a = 1'b0;
      if ($time > 1.5ns) a = 1'b1;
      if ($time > 2.1ms) a = 1'b0;
      if ($time > 1_000ns) a = 1'b1;
      if ($time > 1500ps) a = 1'b0;
      if ($time > 2500ps) a = 1'b1;
      if ($time > 0.5ns) a = 1'b0;
      if ($time > 9200s) a = 1'b1;
      if ($time > 3.3ps) a = 1'b0;
    end
  end
endmodule
